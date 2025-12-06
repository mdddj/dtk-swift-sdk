// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DTKExample",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "DTKExample",
            targets: ["DTKExample"]
        )
    ],
    dependencies: [
        // Reference to the local DTK Swift SDK
        .package(path: "../../..")
    ],
    targets: [
        .target(
            name: "DTKExample",
            dependencies: [
                .product(name: "DTKSwiftSDK", package: "dtk-swift-sdk")
            ]
        )
    ]
)
