// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "HardenKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .watchOS(.v8),
        .tvOS(.v15),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "HardenKit",
            targets: ["HardenKit"]
        ),
        .library(
            name: "HardenKeychain",
            targets: ["HardenKeychain"]
        )
    ],
    targets: [
        .target(
            name: "HardenKit",
            dependencies: [
                "HardenKeychain"
            ]
        ),
        .target(
            name: "HardenKeychain"
        ),
        .testTarget(
            name: "HardenKitTests",
            dependencies: ["HardenKit"]
        ),
        .testTarget(
            name: "HardenKeychainTests",
            dependencies: ["HardenKeychain"]
        )
    ]
)
