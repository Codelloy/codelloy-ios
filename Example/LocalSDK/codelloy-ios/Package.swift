// swift-tools-version: 6.2
import PackageDescription

// For unreleased code only (Example/README.md). The folder name is the package identity: it must stay codelloy-ios, so that
// this package takes the place of the remote one in Example/LocalSDK/CodelloyExample.xcworkspace.
let package = Package(
    name: "CodelloySDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "CodelloySDK", targets: ["CodelloySDK"])
    ],
    targets: [
        .binaryTarget(name: "CodelloySDK", path: "CodelloySDK.xcframework.zip")
    ]
)
