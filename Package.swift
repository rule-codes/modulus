// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "modulus",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Modulus", targets: ["Modulus"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/stress", branch: "main"),
        .package(url: "https://github.com/rule-codes/strain", branch: "main"),
    ],
    targets: [
        .target(
            name: "Modulus",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Stress", package: "stress"),
                .product(name: "Strain", package: "strain"),
            ]
        ),
        .testTarget(
            name: "Modulus Tests",
            dependencies: [
                .target(name: "Modulus"),
                .product(name: "Quantity Test Support", package: "quantity"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
