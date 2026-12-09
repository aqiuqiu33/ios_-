#!/usr/bin/env bash
# 在 CI 上把 .app 装进模拟器并截图。机型和运行时都从 simctl 实时探测，不做硬编码假设。
set -uo pipefail

BUNDLE_ID="com.local.ItemTracker"
PRODUCT_DIR="DerivedData/Build/Products/Debug-iphonesimulator"

echo "== Xcode 版本 =="
xcodebuild -version

echo "== 可用运行时 =="
xcrun simctl list runtimes

SELECTION=$(python3 - "$PRODUCT_DIR" <<'PY'
import json, re, subprocess, sys

def json_list(kind):
    return json.loads(subprocess.check_output(["xcrun", "simctl", "list", "-j", kind]))

runtimes = [r for r in json_list("runtimes")["runtimes"]
            if r.get("isAvailable") and r["identifier"].startswith("com.apple.CoreSimulator.SimRuntime.iOS-")]
if not runtimes:
    sys.exit("没有找到可用的 iOS 模拟器运行时")

def version_key(r):
    return [int(x) for x in re.findall(r"\d+", r.get("version", "0"))[:3]] or [0]

runtimes.sort(key=version_key, reverse=True)

devicetypes = json_list("devicetypes")["devicetypes"]
for runtime in runtimes:
    candidates = [d for d in devicetypes
                  if d["name"].startswith("iPhone") and runtime["identifier"] in d.get("supportedRuntimes", [])]
    if not candidates:
        continue

    def score(d):
        digits = re.findall(r"\d+", d["name"])
        return (0 if "Pro" in d["name"] else 1, -max((int(x) for x in digits), default=0), d["name"])

    candidates.sort(key=score)
    print(runtime["identifier"])
    print(candidates[0]["identifier"])
    break
else:
    sys.exit("所有 iOS 运行时下都找不到 iPhone 机型")
PY
)

if test $? -ne 0 || test -z "$SELECTION"; then
  echo "探测模拟器机型失败"
  xcrun simctl list devicetypes
  exit 1
fi

RUNTIME=$(echo "$SELECTION" | sed -n '1p')
DEVICETYPE=$(echo "$SELECTION" | sed -n '2p')
echo "运行时: $RUNTIME"
echo "机型: $DEVICETYPE"

UDID=$(xcrun simctl create "CI-Phone" "$DEVICETYPE" "$RUNTIME") || exit 1
echo "模拟器: $UDID"
trap 'xcrun simctl delete "$UDID" >/dev/null 2>&1 || true' EXIT

xcrun simctl boot "$UDID" || exit 1
xcrun simctl bootstatus "$UDID" -b || exit 1

APP=$(find "$PRODUCT_DIR" -maxdepth 1 -name '*.app' | head -1)
if test -z "$APP"; then
  echo "编译产物里没找到 .app"
  ls -la "$PRODUCT_DIR"
  exit 1
fi
echo "应用包: $APP"

xcrun simctl install "$UDID" "$APP" || exit 1

shoot() {
  local tag="$1"
  shift
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" >/dev/null 2>&1 || true
  if ! xcrun simctl launch "$UDID" "$BUNDLE_ID" "$@"; then
    echo "启动失败: $tag"
    return 1
  fi
  sleep 15
  xcrun simctl io "$UDID" screenshot "screenshot-$tag.png" || return 1
  echo "已截图: screenshot-$tag.png"
}

FAIL=0
shoot home -ItemTrackerDemoData || FAIL=1
shoot stats -ItemTrackerDemoData -ItemTrackerTab stats || FAIL=1

xcrun simctl spawn "$UDID" log show --style compact --last 3m \
  --predicate "process == \"ItemTracker\"" > app-log.txt 2>/dev/null || true

exit $FAIL
