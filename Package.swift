// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FalconetaCapacitorWifiConnect",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "FalconetaCapacitorWifiConnect",
            targets: ["Plugin"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
    ],
    targets: [
        .target(
            name: "Plugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "Cordova", package: "capacitor"),
            ],
            path: "ios/Plugin",
            exclude: ["Info.plist"]
        ),
        .testTarget(
            name: "PluginTests",
            dependencies: ["Plugin"],
            path: "ios/PluginTests",
            exclude: ["Info.plist"]
        ),
    ]
)
