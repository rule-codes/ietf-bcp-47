// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ietf-bcp-47",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF BCP 47", targets: ["IETF BCP 47"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-bcp", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF BCP 47",
            dependencies: [
                .product(name: "IETF BCP", package: "ietf-bcp"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
            ]
        ),
        .testTarget(
            name: "IETF BCP 47 Tests",
            dependencies: [
                .target(name: "IETF BCP 47")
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
