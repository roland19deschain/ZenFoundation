// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenFoundation",
	platforms: [
		.iOS(.v26),
		.tvOS(.v26),
		.macOS(.v26),
		.watchOS(.v26)
	],
	products: [
		.library(
			name: "ZenFoundation",
			type: .static,
			targets: ["ZenFoundation"]
		)
	],
	dependencies: [],
	targets: [
		.target(
			name: "ZenFoundation",
			dependencies: [],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenFoundationTests",
			dependencies: ["ZenFoundation"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
