// swift-tools-version:6.4

import PackageDescription

var package = Package(
  name: "Superhighway",
  platforms: [.iOS(.v15), .watchOS(.v9), .tvOS(.v15), .macOS(.v12)],
  products: [
    .library(
      name: "Superhighway",
      targets: ["Superhighway"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-http-types.git", from: "1.9.0")
  ],
  targets: [
    .target(
      name: "Superhighway",
      dependencies: []
    ),
    .target(
      name: "HTTPTypesSuperhighway",
      dependencies: [
        .product(name: "HTTPTypes", package: "swift-http-types"),
        .product(name: "HTTPTypesFoundation", package: "swift-http-types"),
        "Superhighway"
      ]
    ),
    .testTarget(
      name: "SuperhighwayTests",
      dependencies: ["Superhighway"]
    )
  ],
  swiftLanguageModes: [.v5]
)
