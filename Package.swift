// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MoleGUI",
    defaultLocalization: "en",
    platforms: [.macOS(.v14)],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "MoleGUI",
            dependencies: [],
            path: "Sources/MoleGUI",
            resources: [.process("Resources")],
            swiftSettings: [.unsafeFlags(["-parse-as-library"])]
        ),
    ]
)