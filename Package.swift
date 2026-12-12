// swift-tools-version: 6.0

import PackageDescription

// xtool builds an app from exactly one library product; the sources live under Sources/
let package = Package(
    name: "ItemTracker",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "ItemTracker",
            targets: ["ItemTracker"]
        )
    ],
    targets: [
        .target(
            name: "ItemTracker",
            path: "Sources"
        )
    ],
    swiftLanguageModes: [.v5]
)
