// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorFileTransfer",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorFileTransfer",
            targets: ["FileTransferPlugin"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/ionic-team/ion-ios-filetransfer.git", from: "2.1.0")
    ],
    targets: [
        .target(
            name: "FileTransferPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "IONFileTransferLib", package: "ion-ios-filetransfer")
            ],
            path: "ios/Sources/FileTransferPlugin",
            // SPM resolves IONFileTransferLib 2.1.0+, which sends the web view's cookies. The CocoaPods
            // dependency pins 2.0.0 (2.1.0 is not on the read-only trunk) and does not set this flag.
            swiftSettings: [.define("IONFILETRANSFERLIB_WEBVIEW_COOKIES")]),
        .testTarget(
            name: "FileTransferPluginTests",
            dependencies: ["FileTransferPlugin"],
            path: "ios/Tests/FileTransferPluginTests")
    ]
)
