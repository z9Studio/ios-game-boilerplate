// swift-tools-version: 6.0
import PackageDescription

// Game logic lives here, free of UIKit/SpriteKit, so it builds and tests with plain `swift test`.
let package = Package(
    name: "GameCore",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "GameCore", targets: ["GameCore"])
    ],
    targets: [
        .target(name: "GameCore"),
        .testTarget(name: "GameCoreTests", dependencies: ["GameCore"]),
    ]
)
