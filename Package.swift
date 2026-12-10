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
        // Umbrella: re-exporta todos los módulos.
        .library(
            name: "HardenKit",
            targets: ["HardenKit"]
        ),
        // Módulos independientes: el consumidor puede depender solo del que necesita.
        .library(
            name: "HardenKeychain",
            targets: ["HardenKeychain"]
        ),
        .library(
            name: "HardenBiometrics",
            targets: ["HardenBiometrics"]
        ),
        .library(
            name: "HardenPinning",
            targets: ["HardenPinning"]
        ),
        .library(
            name: "HardenJailbreak",
            targets: ["HardenJailbreak"]
        )
    ],
    targets: [
        .target(
            name: "HardenKit",
            dependencies: [
                "HardenKeychain",
                "HardenBiometrics",
                "HardenPinning",
                "HardenJailbreak"
            ]
        ),
        .target(name: "HardenKeychain"),
        .target(name: "HardenBiometrics"),
        .target(name: "HardenPinning"),
        .target(name: "HardenJailbreak"),
        .testTarget(
            name: "HardenKitTests",
            dependencies: ["HardenKit"]
        ),
        .testTarget(
            name: "HardenKeychainTests",
            dependencies: ["HardenKeychain"]
        ),
        .testTarget(
            name: "HardenBiometricsTests",
            dependencies: ["HardenBiometrics"]
        ),
        .testTarget(
            name: "HardenPinningTests",
            dependencies: ["HardenPinning"]
        ),
        .testTarget(
            name: "HardenJailbreakTests",
            dependencies: ["HardenJailbreak"]
        )
    ]
)
