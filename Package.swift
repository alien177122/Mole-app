// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MoleGUI",
    platforms: [.macOS(.v14)],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "MoleGUI",
            dependencies: [],
            path: "Sources/MoleGUI",
            swiftSettings: [.unsafeFlags(["-parse-as-library"])]
        ),
    ]
)