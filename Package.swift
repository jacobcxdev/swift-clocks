// swift-tools-version: 5.9

import PackageDescription

let package = Package(
  name: "swift-clocks",
  // NB: While the `Clock` protocol is iOS 16+, etc., the package should support earlier platforms
  //     so that depending libraries and applications can conditionally use the library via
  //     availability checks.
  platforms: [
    .iOS(.v16),
    .macOS(.v13),
    .tvOS(.v16),
    .watchOS(.v9),
  ],
  products: [
    .library(
      name: "Clocks",
      targets: ["Clocks"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.0.0"),
    .package(url: "https://github.com/pointfreeco/swift-concurrency-extras", from: "1.0.0"),
    .package(url: "https://github.com/pointfreeco/xctest-dynamic-overlay", from: "1.2.2"),
    .package(url: "https://source.skip.tools/skip-fuse-ui.git", from: "1.0.0"),
    .package(url: "https://source.skip.tools/swift-jni.git", from: "0.3.0"),
  ],
  targets: [
    .target(
      name: "Clocks",
      dependencies: [
        .product(name: "ConcurrencyExtras", package: "swift-concurrency-extras"),
        .product(name: "IssueReporting", package: "xctest-dynamic-overlay"),
        .product(name: "SkipFuseUI", package: "skip-fuse-ui", condition: .when(platforms: [.android])),
        .product(name: "SwiftJNI", package: "swift-jni", condition: .when(platforms: [.android])),
      ]
    ),
    .testTarget(
      name: "ClocksTests",
      dependencies: [
        "Clocks"
      ]
    ),
  ]
)

for target in package.targets {
  target.swiftSettings = target.swiftSettings ?? []
  target.swiftSettings!.append(contentsOf: [
    .enableExperimentalFeature("StrictConcurrency")
  ])
}
