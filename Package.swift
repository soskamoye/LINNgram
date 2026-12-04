// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AyuGramCore",
    platforms: [
        .iOS(.v15),
        .macOS(.v13),
    ],
    products: [
        .library(name: "AyuGramCore", targets: ["AyuGramCore"]),
    ],
    targets: [
        .target(name: "AyuGramCore"),
        .testTarget(name: "AyuGramCoreTests", dependencies: ["AyuGramCore"]),
    ]
)
