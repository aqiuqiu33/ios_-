# CI 编译报告

- 提交: `22649a2164dc902106c7e36ed2527eb4d9e6e9b5`
- 分支: `main`
- 运行: https://github.com/aqiuqiu33/ios_-/actions/runs/48206442309

## error 行

```
/Users/runner/work/ios_-/ios_-/Sources/Models/Tag.swift:12:32: error: type 'Schema.Relationship.DeleteRule' has no member 'nilify'
```

## 日志尾部

```
                              ~^~~~~~

Failed frontend command:
/Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swift-frontend -frontend -emit-module -experimental-skip-non-inlinable-function-bodies-without-types /Users/runner/work/ios_-/ios_-/Sources/Support/AppTheme.swift /Users/runner/work/ios_-/ios_-/Sources/Support/AssetColor.swift /Users/runner/work/ios_-/ios_-/Sources/Models/AssetStatistics.swift /Users/runner/work/ios_-/ios_-/Sources/Views/AssetSummaryCard.swift /Users/runner/work/ios_-/ios_-/Sources/Views/CategoryItemsView.swift /Users/runner/work/ios_-/ios_-/Sources/Support/DemoSeeder.swift /Users/runner/work/ios_-/ios_-/Sources/Support/Formatting.swift /Users/runner/work/ios_-/ios_-/Sources/Views/FormulaEditor.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaError.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaEvaluator.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaInput.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaParser.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaPreset.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaVariable.swift /Users/runner/work/ios_-/ios_-/Sources/Views/HomeView.swift /Users/runner/work/ios_-/ios_-/Sources/Storage/ImageStore.swift /Users/runner/work/ios_-/ios_-/Sources/Models/Item.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemCardView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemDetailView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemEditorView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemThumbnail.swift /Users/runner/work/ios_-/ios_-/Sources/App/ItemTrackerApp.swift /Users/runner/work/ios_-/ios_-/Sources/Views/RootView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/StatsView.swift /Users/runner/work/ios_-/ios_-/Sources/Models/Tag.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagFormView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagManageView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagPickerView.swift -target arm64-apple-ios17.0-simulator -disable-cross-import-overlay-search -swift-module-cross-import PhotosUI /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/System/Library/Frameworks/PhotosUI.framework/Modules/PhotosUI.swiftcrossimport/SwiftUI.swiftoverlay -swift-module-cross-import PhotosUI /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk/System/Library/Frameworks/PhotosUI.framework/Modules/PhotosUI.swiftcrossimport/WidgetKit.swiftoverlay -swift-module-cross-import PhotosUI /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk/System/Library/Frameworks/PhotosUI.framework/Modules/PhotosUI.swiftcrossimport/SwiftUI.swiftoverlay -swift-module-cross-import PhotosUI /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk/System/Library/Frameworks/PhotosUI.framework/Modules/PhotosUI.swiftcrossimport/WidgetKit.swiftoverlay -swift-module-cross-import SwiftData /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk/System/Library/Frameworks/SwiftData.framework/Modules/SwiftData.swiftcrossimport/CoreData.swiftoverlay -swift-module-cross-import SwiftData /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk/System/Library/Frameworks/SwiftData.framework/Modules/SwiftData.swiftcrossimport/SwiftUI.swiftoverlay -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libFoundationMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#FoundationMacros -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libObservationMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#ObservationMacros -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libPreviewsMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#PreviewsMacros -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libSwiftDataMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#SwiftDataMacros -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libSwiftMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#SwiftMacros -load-resolved-plugin /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins/libSwiftUIMacros.dylib\#/Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server\#SwiftUIMacros -disable-implicit-swift-modules -Xcc -fno-implicit-modules -Xcc -fno-implicit-module-maps -explicit-swift-module-map-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker-dependencies-1.json -Xllvm -aarch64-use-tbi -enable-objc-interop -sdk /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator26.5.sdk -I /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator -F /Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator -no-color-diagnostics -Xcc -fno-color-diagnostics -enable-testing -g -debug-info-format\=dwarf -dwarf-version\=4 -module-cache-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/SwiftExplicitPrecompiledModules -swift-version 5 -Onone -D DEBUG -serialize-debugging-options -const-gather-protocols-file /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker_const_extract_protocols.json -enable-experimental-feature DebugDescriptionMacro -enable-bare-slash-regex -empty-abi-descriptor -validate-clang-modules-once -clang-build-session-file /Users/runner/work/ios_-/ios_-/DerivedData/ModuleCache.noindex/Session.modulevalidation -Xcc -working-directory -Xcc /Users/runner/work/ios_-/ios_- -enable-anonymous-context-mangled-names -file-compilation-dir /Users/runner/work/ios_-/ios_- -Xcc -D_LIBCPP_HARDENING_MODE\=_LIBCPP_HARDENING_MODE_DEBUG -Xcc -ivfsstatcache -Xcc /Users/runner/work/ios_-/ios_-/DerivedData/SDKStatCaches.noindex/iphonesimulator26.5-23F81a-688ef53f1462e2c8f657fdc38a81448ff45c64a1807a658693f2a61704f17a36.sdkstatcache -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/swift-overrides.hmap -Xcc -iquote -Xcc /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-generated-files.hmap -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-own-target-headers.hmap -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-all-target-headers.hmap -Xcc -iquote -Xcc /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/ItemTracker-project-headers.hmap -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Products/Debug-iphonesimulator/include -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/DerivedSources-normal/arm64 -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/DerivedSources/arm64 -Xcc -I/Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/DerivedSources -Xcc -DDEBUG\=1 -no-auto-bridging-header-chaining -module-name ItemTracker -frontend-parseable-output -disable-clang-spi -clang-target arm64-apple-ios26.5-simulator -target-sdk-version 26.5 -target-sdk-name iphonesimulator26.5 -in-process-plugin-server-path /Applications/Xcode_26.6.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift/host/libSwiftInProcPluginServer.dylib -emit-module-doc-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.swiftdoc -emit-module-source-info-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.swiftsourceinfo -emit-objc-header-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker-Swift.h -serialize-diagnostics-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker-primary-emit-module.dia -emit-dependencies-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker-primary-emit-module.d -o /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.swiftmodule -emit-abi-descriptor-path /Users/runner/work/ios_-/ios_-/DerivedData/Build/Intermediates.noindex/ItemTracker.build/Debug-iphonesimulator/ItemTracker.build/Objects-normal/arm64/ItemTracker.abi.json
SwiftCompile normal arm64 Compiling\ ItemEditorView.swift,\ ItemThumbnail.swift,\ ItemTrackerApp.swift,\ RootView.swift,\ StatsView.swift,\ Tag.swift,\ TagFormView.swift,\ TagManageView.swift,\ TagPickerView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemEditorView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemThumbnail.swift /Users/runner/work/ios_-/ios_-/Sources/App/ItemTrackerApp.swift /Users/runner/work/ios_-/ios_-/Sources/Views/RootView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/StatsView.swift /Users/runner/work/ios_-/ios_-/Sources/Models/Tag.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagFormView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagManageView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/TagPickerView.swift (in target 'ItemTracker' from project 'ItemTracker')
SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/ItemEditorView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/ItemThumbnail.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/App/ItemTrackerApp.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/RootView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/StatsView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Models/Tag.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/TagFormView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/TagManageView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/TagPickerView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 Compiling\ FormulaInput.swift,\ FormulaParser.swift,\ FormulaPreset.swift,\ FormulaVariable.swift,\ HomeView.swift,\ ImageStore.swift,\ Item.swift,\ ItemCardView.swift,\ ItemDetailView.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaInput.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaParser.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaPreset.swift /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaVariable.swift /Users/runner/work/ios_-/ios_-/Sources/Views/HomeView.swift /Users/runner/work/ios_-/ios_-/Sources/Storage/ImageStore.swift /Users/runner/work/ios_-/ios_-/Sources/Models/Item.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemCardView.swift /Users/runner/work/ios_-/ios_-/Sources/Views/ItemDetailView.swift (in target 'ItemTracker' from project 'ItemTracker')
SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaInput.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaParser.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaPreset.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Formula/FormulaVariable.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/HomeView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Storage/ImageStore.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Models/Item.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/ItemCardView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftCompile normal arm64 /Users/runner/work/ios_-/ios_-/Sources/Views/ItemDetailView.swift (in target 'ItemTracker' from project 'ItemTracker')
    cd /Users/runner/work/ios_-/ios_-
    

SwiftEmitModule normal x86_64 Emitting\ module\ for\ ItemTracker (in target 'ItemTracker' from project 'ItemTracker')

```
