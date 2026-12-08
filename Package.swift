// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "ScanbotBarcodeSDKNativeWrapper",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ScanbotBarcodeSDKWrapper",
            targets: ["ScanbotBarcodeSDKWrapper", "ScanbotBarcodeSDKWrapperDependencies"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/doo/scanbot-barcode-scanner-sdk-ios-spm", exact: "11.0.0-RC8")
    ],
    targets: [
        .binaryTarget(
            name: "ScanbotBarcodeSDKWrapper",
            url: "https://download.scanbot.io/sdk/barcode-sdk-wrapper/ios/xcframework/scanbot-barcode-sdk-wrapper-xcframework-11.0.0.zip",
            checksum: "db1cb6681027c1c27a46174d643555063b6b2469145a71faf6284147bc9fea43"
        ),
        .target(
            name: "ScanbotBarcodeSDKWrapperDependencies",
            dependencies: [
                .product(name: "ScanbotBarcodeScannerSDK", package: "scanbot-barcode-scanner-sdk-ios-spm")
            ],
            path: "Sources/ScanbotBarcodeSDKWrapperDependencies"
        )
    ]
)
