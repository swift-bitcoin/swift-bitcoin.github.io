// swift-tools-version:6.4
import PackageDescription

let package = Package(
    name: "SwiftBitcoin",
    platforms: [.macOS(.v27)],
    dependencies: [
        .package(url: "https://github.com/swiftysites/swiftysites", from: "2.0.0")],
    targets: [
        .executableTarget(
            name: "generate",
            dependencies: [
                .product(name: "SwiftySites", package: "swiftysites")
            ],
            path: "src")])
