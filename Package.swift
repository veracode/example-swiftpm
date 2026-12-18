// swift-tools-version: 5.9
//
// Regression-test fixture for the Veracode SCA agent's SwiftPM support.
//
// Direct dependencies are pinned with `exact:` so the resolved graph never
// drifts; Package.resolved is committed so both the native collector
// (`swift package show-dependencies`) and the quickscan collector
// (`srcclr scan --quick`) see the same pins.
import PackageDescription

let package = Package(
    name: "ExampleSwiftPM",
    dependencies: [
        .package(url: "https://github.com/apple/swift-log.git", exact: "1.6.1"),
        .package(url: "https://github.com/apple/swift-nio.git", exact: "2.65.0"),
    ],
    targets: [
        .executableTarget(
            name: "ExampleSwiftPM",
            dependencies: [
                .product(name: "Logging", package: "swift-log"),
                .product(name: "NIOCore", package: "swift-nio"),
            ]
        ),
    ]
)
