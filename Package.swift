// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "JRLDesktop",
    platforms: [.macOS(.v14)],
    products: [.library(name: "JRLDesktop", targets: ["JRLDesktop"])],
    targets: [.target(name: "JRLDesktop")]
)
