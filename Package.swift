// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ball",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Ball", targets: ["Ball"]), .library(name: "Ball Test Support", targets: ["Ball Test Support"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(url: "https://github.com/rule-codes/point", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .target(
            name: "Ball",
            dependencies: [
                .product(name: "Magnitude", package: "magnitude")
            ]
        ),
        .target(
            name: "Ball Test Support",
            dependencies: [.target(name: "Ball")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Ball Tests",
            dependencies: [
                .target(name: "Ball Test Support"),
                .target(name: "Ball"),
                .product(name: "Point", package: "point"),
                .product(name: "Tagged", package: "tagged"),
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
