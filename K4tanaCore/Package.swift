// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "K4tanaCore",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "K4tanaCore", targets: ["K4tanaCore"])
    ],
    targets: [
        .target(name: "K4tanaCore")
    ]
)
