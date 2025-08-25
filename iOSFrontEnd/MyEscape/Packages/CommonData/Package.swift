// The swift-tools-version declares the minimum version of Swift required to build this package.
// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "CommonData",
    platforms: [
        .iOS(.v13)
    ],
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
            dependencies: [],
            swiftSettings: [
                // ✅ Enable library evolution (like BUILD_LIBRARY_FOR_DISTRIBUTION=YES in Xcode)
                .unsafeFlags(["-Xfrontend", "-enable-library-evolution"])
            ]
        ),
        .testTarget(
            name: "CommonDataTests",
            dependencies: ["CommonData"]
        )
    ]
)
