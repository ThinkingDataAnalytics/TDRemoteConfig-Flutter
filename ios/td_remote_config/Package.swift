// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "td_remote_config",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "td-remote-config", targets: ["td_remote_config"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/ThinkingDataAnalytics/TDRemoteConfig-iOS-SDK.git", exact: "1.3.4")
    ],
    targets: [
        .target(
            name: "td_remote_config",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "TDRemoteConfig", package: "TDRemoteConfig-iOS-SDK")
            ]
        )
    ]
)
