// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "skip-xml",
    defaultLocalization: "en",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9), .macCatalyst(.v16)],
    products: [
        .library(name: "SkipXML", targets: ["SkipXML"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-foundation.git", from: "1.0.0"),
    ],
    targets: [
        .target(name: "SkipXML", dependencies: [
            .product(name: "SkipFoundation", package: "skip-foundation")
        ], linkerSettings: [.linkedLibrary("z", .when(platforms: [.linux, .android]))],
        plugins: [.plugin(name: "skipstone", package: "skip")]),
        .testTarget(name: "SkipXMLTests", dependencies: [
            "SkipXML",
            .product(name: "SkipTest", package: "skip")
        ], resources: [.process("Resources")], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)
