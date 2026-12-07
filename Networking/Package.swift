// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

/// Defines the Networking Swift Package.
///
/// Provides reusable networking functionality for the
/// modular iOS application.
///
let package = Package(
    name: "Networking",
    
    // Minimum supported iOS version.
        platforms: [
            .iOS(.v17)
        ],
    
    // Public library product exposed to other packages.
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Networking",
            targets: ["Networking"]
        ),
    ],
    
    // Local package dependencies.
    dependencies: [
        // Reuse shared models, protocols, and errors from AppCore.
        .package(path: "../AppCore")
    ],
    
    // Package implementation and testing targets.
    targets: [
        // Main Networking module.
        .target(
            name: "Networking",
            dependencies: ["AppCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        // Unit testing target for Networking.
        .testTarget(
            name: "NetworkingTests",
            dependencies: ["Networking","AppCore"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
