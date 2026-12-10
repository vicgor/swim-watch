// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "SwimCore",
    platforms: [.watchOS(.v11), .iOS(.v18), .macOS(.v15)],
    products: [
        .library(name: "Features", targets: ["Features"]),
        .library(name: "SharedSnapshot", targets: ["SharedSnapshot"]),
        .library(name: "AppServices", targets: ["AppServices"]),
    ],
    targets: [
        .target(name: "Domain"),
        .target(name: "SharedSnapshot"),
        .target(name: "Persistence", dependencies: ["Domain"]),
        .target(name: "Sync", dependencies: ["Domain"]),
        .target(name: "Motion", dependencies: ["Domain"]),
        .target(name: "Health", dependencies: ["Domain"]),
        .target(
            name: "AppServices",
            dependencies: ["Domain", "SharedSnapshot", "Persistence", "Sync", "Motion", "Health"]
        ),
        .target(name: "Features", dependencies: ["AppServices"]),
        .testTarget(name: "DomainTests", dependencies: ["Domain"], resources: [.copy("Fixtures")]),
        .testTarget(name: "SharedSnapshotTests", dependencies: ["SharedSnapshot"]),
        .testTarget(name: "AppServicesTests", dependencies: ["AppServices"]),
        .testTarget(name: "FeaturesTests", dependencies: ["Features"]),
    ],
    swiftLanguageModes: [.v6]
)
