// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "tagged",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Tagged", targets: ["Tagged"])
    ],
    dependencies: [

        .package(
            url: "https://github.com/rule-codes/carrier",
            branch: "main"
        )
    ],
    targets: [
        .target(
            name: "Tagged",
            dependencies: [
                .product(name: "Carrier", package: "carrier")
            ],
            path: "Sources/Tagged"
        ),
        .testTarget(
            name: "Tagged Tests",
            dependencies: [
                .target(name: "Tagged"),
                .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Tagged Tests"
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
