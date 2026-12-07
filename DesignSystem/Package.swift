// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

/// Defines the DesignSystem Swift Package.
///
/// This package provides reusable SwiftUI colors, typography,
/// buttons, and loading components for the main application.
let package = Package(
    /// Package name.
    name: "DesignSystem",
    /// Minimum supported platform version.
        platforms: [
            .iOS(.v17)
        ],
    /// Public library product exposed to other packages and apps.
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DesignSystem",
            targets: ["DesignSystem"]
        ),
    ],
    /// Package targets.
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DesignSystem",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        /// Unit test target for DesignSystem.
        .testTarget(
            name: "DesignSystemTests",
            dependencies: ["DesignSystem"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
