
// swift-tools-version: 6.0

import PackageDescription

/// Defines the AppCore Swift Package.
///
/// AppCore provides shared models, protocols, and error
/// definitions used throughout the modular application.
///
let package = Package(
    name: "AppCore",
    
    // Minimum supported platform.
    platforms: [
        .iOS(.v17)
    ],
    // Public library products exposed to other packages.
    products: [
        .library(
            name: "AppCore",
            targets: ["AppCore"]
        )
    ],
    // Package targets and their dependencies.
    targets: [
        // Main AppCore module.
        .target(
            name: "AppCore"
        ),
        // Unit testing target for AppCore.
        .testTarget(
            name: "AppCoreTests",
            dependencies: ["AppCore"]
        )
    ]
)
