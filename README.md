# SwiftModularArchitecture

A modular iOS application built using Swift 6, SwiftUI, MVVM, and Swift Package Manager.

## Key Features
- Modular architecture with independent Swift Packages.
- MVVM and dependency injection.
- Reusable SwiftUI components.
- Async/await and actor-based networking.
- Local data persistence.
- Protocol-oriented programming.
- Swift 6 concurrency and Sendable.
- Unit testing with XCTest.

## Architecture

```text
SwiftModularArchitecture
│
├── App
│   ├── Views
│   ├── ViewModels
│   ├── AppContainer
│   └── Coordinators
│
├── AppCore
│   ├── Models
│   ├── Protocols
│   └── Errors
│
├── DesignSystem
│   ├── Colors
│   ├── Typography
│   └── Components
│
├── Networking
│   ├── APIClient
│   ├── API Services
│   └── Repositories
│
└── Persistence
    └── UserLocalStore
```

## Package Dependencies

- AppCore – Shared models, protocols, and errors.
- DesignSystem – Reusable UI components and styling.
- Networking – REST API communication using URLSession.
- Persistence – Local storage using UserDefaults.
- App – Integrates all packages using dependency injection.

## Technologies
- Swift 6
- SwiftUI
- Swift Package Manager
- MVVM
- URLSession
- async/await
- Actors and Sendable
- Observation
- UserDefaults
- XCTest

## Getting Started

1. Clone the repository.
2. Open `SwiftModularArchitecture.xcodeproj`.
3. Resolve local package dependencies.
4. Select an iOS Simulator.
5. Build with `Command + B`.
6. Run with `Command + R`.
7. Test with `Command + U`.
