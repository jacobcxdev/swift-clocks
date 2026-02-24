// swift-tools-version: 5.9

import PackageDescription

let package = Package(
  name: "swift-clocks",
  // NB: While the `Clock` protocol is iOS 16+, etc., the package should support earlier platforms
  //     so that depending libraries and applications can conditionally use the library via
  //     availability checks.
  platforms: [
    .iOS(.v13),
    .macOS(.v10_15),
    .tvOS(.v13),
    .watchOS(.v6),
  ],
  products: [
    .library(
      name: "Clocks",
      targets: ["Clocks"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.0.0"),
    .package(path: "../swift-concurrency-extras"),
    .package(path: "../xctest-dynamic-overlay"),
    .package(path: "../skip-fuse-ui"),
  ],
  targets: [
    .target(
      name: "Clocks",
      dependencies: [
        .product(name: "ConcurrencyExtras", package: "swift-concurrency-extras"),
        .product(name: "IssueReporting", package: "xctest-dynamic-overlay"),
        .product(name: "SkipFuseUI", package: "skip-fuse-ui", condition: .when(platforms: [.android])),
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
