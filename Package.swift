// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAudioRecorder",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAudioRecorder",
            targets: ["CapacitorAudioRecorderPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorAudioRecorderPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorAudioRecorderPlugin"),
        .testTarget(
            name: "CapacitorAudioRecorderPluginTests",
            dependencies: ["CapacitorAudioRecorderPlugin"],
            path: "ios/Tests/CapacitorAudioRecorderPluginTests")
    ]
)
