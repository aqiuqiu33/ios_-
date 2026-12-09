# CI 报告

- 提交: `7ae714ae1cf4d1bda422149976f29c4dc637ccd0`
- 分支: `main`
- 运行: https://github.com/aqiuqiu33/ios_-/actions/runs/48211508960

## 编译 error 行

```
（编译阶段没有 error）
```

## 模拟器步骤日志尾部

```
== Xcode ==
Xcode 26.6
Build version 17F113
== iOS 运行时 ==
复用已有模拟器: ([26, 5], 'iPhone 17e', 'D549B314-B6F9-409C-96DA-7AB35CD691EC') (([26, 5], 'iPhone 17 Pro Max', '53F06185-FD9D-4901-B900-E241B9D45EB6'))
（已在运行，跳过 boot）
Invalid device: ([26, 5], 'iPhone 17 Pro Max', '53F06185-FD9D-4901-B900-E241B9D45EB6')
```

## 编译日志尾部

```
Ld /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/Binary/ItemTracker normal arm64 (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang -Xlinker -reproducible -target arm64-apple-ios17.0-simulator -isysroot /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk -O0 -L/Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator -F/Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator -Xlinker -rpath -Xlinker @executable_path -Xlinker -rpath -Xlinker @executable_path/Frameworks -rdynamic -Xlinker -no_deduplicate -Xlinker -objc_abi_version -Xlinker 2 -e ___debug_blank_executor_main -Xlinker -sectcreate -Xlinker __TEXT -Xlinker __debug_dylib -Xlinker /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-DebugDylibPath-normal-arm64.txt -Xlinker -sectcreate -Xlinker __TEXT -Xlinker __debug_instlnm -Xlinker /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-DebugDylibInstallName-normal-arm64.txt -Xlinker -filelist -Xlinker /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-ExecutorLinkFileList-normal-arm64.txt /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/Binary/ItemTracker.debug.dylib -o /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/Binary/ItemTracker

CreateUniversalBinary /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/ItemTracker normal arm64\ x86_64 (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/lipo -create /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/Binary/ItemTracker /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/x86_64/Binary/ItemTracker -output /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/ItemTracker

ExtractAppIntentsMetadata (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/appintentsmetadataprocessor --toolchain-dir /var/run/com.apple.security.cryptexd/mnt/com.apple.MobileAsset.MetalToolchain-v17.6.109.0.1zGxAQ/Metal.xctoolchain --module-name ItemTracker --sdk-root /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk --xcode-version 17F113 --platform-family iOS --deployment-target 17.0 --bundle-identifier com.local.ItemTracker --output /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app --target-triple arm64-apple-ios17.0-simulator --target-triple x86_64-apple-ios17.0-simulator --binary-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/ItemTracker --dependency-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker_dependency_info.dat --dependency-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/x86_64/ItemTracker_dependency_info.dat --stringsdata-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ExtractedAppShortcutsMetadata.stringsdata --stringsdata-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/x86_64/ExtractedAppShortcutsMetadata.stringsdata --source-file-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.SwiftFileList --source-file-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/x86_64/ItemTracker.SwiftFileList --metadata-file-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker.DependencyMetadataFileList --static-metadata-file-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker.DependencyStaticMetadataFileList --swift-const-vals-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.SwiftConstValuesFileList --swift-const-vals-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/x86_64/ItemTracker.SwiftConstValuesFileList --compile-time-extraction --deployment-aware-processing --validate-assistant-intents --no-app-shortcuts-localization
2026-12-09 02:16:27.205 appintentsmetadataprocessor[2828:11966] Starting appintentsmetadataprocessor export
2026-12-09 02:16:27.231 appintentsmetadataprocessor[2828:11966] warning: Metadata extraction skipped. No AppIntents.framework dependency found.

CopySwiftLibs /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    builtin-swiftStdLibTool --copy --verbose --scan-executable /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/ItemTracker.debug.dylib --scan-folder /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Frameworks --scan-folder /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/PlugIns --scan-folder /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/SystemExtensions --scan-folder /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Extensions --platform iphonesimulator --toolchain /var/run/com.apple.security.cryptexd/mnt/com.apple.MobileAsset.MetalToolchain-v17.6.109.0.1zGxAQ/Metal.xctoolchain --toolchain /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain --destination /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Frameworks --strip-bitcode --strip-bitcode-tool /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/bitcode_strip --emit-dependency-info /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/SwiftStdLibToolInputDependencies.dep --filter-for-swift-os --back-deploy-swift-span
Ignoring --strip-bitcode because --sign was not passed

AppIntentsSSUTraining (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/appintentsnltrainingprocessor --infoplist-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Info.plist --temp-dir-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ssu --bundle-id com.local.ItemTracker --product-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app --extracted-metadata-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Metadata.appintents --metadata-file-list /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker.DependencyMetadataFileList --source-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app/Info.plist --archive-ssu-assets
2026-12-09 02:16:27.323 appintentsnltrainingprocessor[2850:12019] Parsing options for appintentsnltrainingprocessor
2026-12-09 02:16:27.324 appintentsnltrainingprocessor[2850:12019] Starting AppIntents SSU YAML Generation
2026-12-09 02:16:27.333 appintentsnltrainingprocessor[2850:12019] No AppShortcuts found - Skipping.

RegisterExecutionPolicyException /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    builtin-RegisterExecutionPolicyException /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app

Validate /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    builtin-validationUtility /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app -shallow-bundle -infoplist-subpath Info.plist

Touch /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    /usr/bin/touch -c /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/ItemTracker.app

** BUILD SUCCEEDED **

```
