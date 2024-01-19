// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CommonData",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "CommonData",
            targets: ["CommonData"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "CommonData",
            dependencies: []
        ),
        .testTarget(
            name: "CommonDataTests",
            dependencies: ["CommonData"]
        )
    ]
)
