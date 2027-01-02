// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nl-rsin",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NL RSIN", targets: ["NL RSIN"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/nl-publications", branch: "main"),
    ],
    targets: [
        .target(
            name: "NL RSIN",
            dependencies: [
                .product(name: "Finite", package: "finite"),
                .product(name: "NL", package: "nl-publications"),
            ]
        ),
        .testTarget(
            name: "NL RSIN Tests",
            dependencies: [.target(name: "NL RSIN"), .product(name: "Finite", package: "finite")]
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
