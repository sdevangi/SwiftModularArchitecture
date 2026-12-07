// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

/// Defines the Persistence Swift Package.
///
/// This package provides local data storage functionality
/// for the application.
///
/// It uses AppCore for shared models and provides
/// actor-based persistence operations.
let package = Package(
    /// Package name.
    name: "Persistence",
    
    /// Minimum supported platform version.
        platforms: [
            .iOS(.v17)
        ],
    
    /// Public library product exposed to other modules.
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Persistence",
            targets: ["Persistence"]
        ),
    ],
    /// External package dependencies.
    dependencies: [
            .package(path: "../AppCore")
        ],
    /// Package implementation and test targets.
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Persistence",
            dependencies: ["AppCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        /// Unit test target for Persistence.
        .testTarget(
            name: "PersistenceTests",
            dependencies: ["Persistence","AppCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
