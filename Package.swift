// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "RTUApp",
    defaultLocalization: "tr",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "RTUApp",
            targets: ["RTUApp"]
        ),
        .executable(
            name: "RTUAppTestRunner",
            targets: ["RTUAppTestRunner"]
        )
    ],
    targets: [
        .target(
            name: "RTUApp",
            path: "Sources/RTUApp"
        ),
        .executableTarget(
            name: "RTUAppTestRunner",
            dependencies: ["RTUApp"],
            path: "Tests/RTUAppTests"
        )
    ]
)
