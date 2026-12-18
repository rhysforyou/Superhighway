// swift-tools-version:6.4

import PackageDescription

var package = Package(
  name: "Superhighway",
  platforms: [.iOS(.v18), .watchOS(.v11), .tvOS(.v18), .macOS(.v15)],
  products: [
    .library(
      name: "Superhighway",
      targets: ["Superhighway"],
    )
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-http-types.git", from: "1.9.0"),
  ],
  targets: [
    .target(
      name: "Superhighway",
      dependencies: [
        .product(name: "HTTPTypes", package: "swift-http-types"),
      ]
    ),
    .testTarget(
      name: "SuperhighwayTests",
      dependencies: ["Superhighway"],
    )
  ],
  swiftLanguageModes: [.v6],
)
