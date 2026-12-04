// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "MultiCopy", platforms: [.macOS(.v13)], products: [.executable(name: "MultiCopy", targets: ["MultiCopy"])], targets: [.executableTarget(name: "MultiCopy"), .testTarget(name: "MultiCopyTests", dependencies: ["MultiCopy"])])
