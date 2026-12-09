#!/usr/bin/env bash
# 在 CI 上把 .app 装进模拟器并截图。机型不硬编码：优先复用 runner 已有的 iPhone 模拟器，
# 没有再让 simctl 自己挑运行时新建。
set -uo pipefail

BUNDLE_ID="com.local.ItemTracker"
PRODUCT_DIR="DerivedData/Build/Products/Debug-iphonesimulator"

echo "== Xcode =="
xcodebuild -version

echo "== iOS 运行时 =="
xcrun simctl list runtimes | grep -iA2 "== iOS" | head -10

TARGET=$(python3 - <<'PY' 2>&1
import json, re, subprocess, sys

def simctl_json(*args):
    return json.loads(subprocess.check_output(["xcrun", "simctl", "list", "-j", *args]))

def vkey(text):
    return [int(x) for x in re.findall(r"\d+", text)[:4]] or [0]

groups = simctl_json("devices").get("devices", {})
ready = []
for runtime, devices in groups.items():
    if "SimRuntime.iOS-" not in runtime:
        continue
    for device in devices:
        if device.get("isAvailable") and device.get("name", "").startswith("iPhone"):
            ready.append((vkey(runtime), device["name"], device["udid"]))

if ready:
    ready.sort(key=lambda item: (item[0], item[1]), reverse=True)
    best = ready[0]
    print("EXIST\t%s\t%s" % (best[1], best[2]))
    sys.exit(0)

types = simctl_json("devicetypes").get("devicetypes", {})
names = [entry["name"]
         for entries in types.values()
         for entry in entries
         if entry.get("name", "").startswith("iPhone")]
if not names:
    sys.exit("模拟器列表里找不到任何 iPhone 机型")
names.sort(key=vkey, reverse=True)
print("CREATE\t%s" % names[0])
PY
)

if test $? -ne 0 || test -z "$TARGET"; then
  echo "!! 探测异常，退回直接新建：${TARGET:-（无输出）}"
  DEVICE=$(xcrun simctl list devicetypes 2>/dev/null | grep -oE "iPhone [0-9]+" | sort -u -t' ' -k2,2n | tail -1)
  TARGET="CREATE	${DEVICE:-iPhone 15}"
fi

TARGET=$(printf '%s\n' "$TARGET" | tail -1)
MODE=$(printf '%s' "$TARGET" | cut -f1)
DEVICE=$(printf '%s' "$TARGET" | cut -f2)
CREATED=0

if test "$MODE" = "EXIST"; then
  UDID=$(printf '%s' "$TARGET" | cut -f3)
  echo "复用已有模拟器: $DEVICE ($UDID)"
else
  echo "新建模拟器: $DEVICE"
  UDID=$(xcrun simctl create "CI-Phone" "$DEVICE") || exit 1
  CREATED=1
fi

case "$DEVICE$UDID" in
  *"("*|*"'"*)
    echo "!! 探测结果异常，原始输出: $TARGET"
    exit 1
    ;;
esac

if test "$CREATED" = "1"; then
  trap 'xcrun simctl delete "$UDID" >/dev/null 2>&1 || true' EXIT
fi

BOOT=$(xcrun simctl boot "$UDID" 2>&1) || {
  case "$BOOT" in
    *"already booted"*|*"current state: Booted"*) echo "（模拟器已在运行）" ;;
    *) echo "!! boot 失败: $BOOT"; exit 1 ;;
  esac
}
xcrun simctl bootstatus "$UDID" -b || exit 1

APP=$(find "$PRODUCT_DIR" -maxdepth 1 -name '*.app' | head -1)
if test -z "$APP"; then
  echo "!! 编译产物里没有 .app"
  ls "$PRODUCT_DIR" | head -20
  exit 1
fi
echo "应用包: $APP"

xcrun simctl install "$UDID" "$APP" || exit 1

shoot() {
  local tag="$1"
  shift
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" >/dev/null 2>&1 || true
  local launched
  launched=$(xcrun simctl launch "$UDID" "$BUNDLE_ID" "$@" 2>&1) || {
    echo "!! 启动失败 ($tag): $launched"
    return 1
  }
  echo "进程 $tag: $launched"
  sleep 15
  xcrun simctl io "$UDID" screenshot "screenshot-$tag.png" || return 1
  echo "已截图: screenshot-$tag.png"
}

FAIL=0
shoot home -ItemTrackerDemoData -ItemTrackerSuppressFloorAlert || FAIL=1
shoot stats -ItemTrackerDemoData -ItemTrackerSuppressFloorAlert -ItemTrackerTab stats || FAIL=1
shoot alert -ItemTrackerDemoData || FAIL=1

xcrun simctl spawn "$UDID" log show --style compact --last 3m \
  --predicate 'process == "ItemTracker"' > app-log.txt 2>/dev/null || true

echo "== 结果 =="
ls -la screenshot-*.png 2>/dev/null || echo "没有生成截图"
test "$FAIL" = "0" || echo "!! 截图步骤有失败项"
exit $FAIL
