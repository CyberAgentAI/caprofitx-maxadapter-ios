// swift-tools-version:5.10
import PackageDescription

let package = Package(
  name: "PFXMaxAdapter",
  platforms: [
    .iOS(.v13)
  ],
  products: [
    .library(
      name: "PFXMaxAdapter",
      targets: ["PFXMaxAdapterTarget"]
    ),
  ],
  dependencies: [
    .package(
      url: "https://github.com/CyberAgent/caprofitx-sdk-ios.git",
      "4.7.0"..<"5.0.0"
    ),
    .package(
      url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git",
      "12.4.1"..<"14.0.0"
    ),
  ],
  targets: [
    .target(
      name: "PFXMaxAdapterTarget",
      dependencies: [
        .target(name: "PFXMaxAdapter"),
        .product(name: "ProFitXSDK", package: "caprofitx-sdk-ios"),
        .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
      ],
      path: "PFXMaxAdapterTarget"
    ),
    .binaryTarget(
      name: "PFXMaxAdapter",
      url: "https://github.com/CyberAgentAI/caprofitx-maxadapter-ios/releases/download/4.5.0/PFXMaxAdapter.xcframework.zip",
      checksum: "6209bdadacd604fce3b00af2aeb5fc1f739930c2cc7fda4ca3c7804ae0ed2f33"
    )
  ]
)
