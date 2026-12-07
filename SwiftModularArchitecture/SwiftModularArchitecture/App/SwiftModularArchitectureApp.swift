//
//  SwiftModularArchitectureApp.swift
//  SwiftModularArchitecture
//
//  Created by Devangi Shah on 12/2/26.
//

import SwiftUI

@main

/// The main entry point of the SwiftModularArchitecture application.
///
/// The App protocol manages the application's lifecycle
/// and defines the scenes displayed to the user.
struct SwiftModularArchitectureApp: App {
    
    /// Creates the live dependency container.
    ///
    /// AppContainer provides the repository and local storage
    /// required by the application's view models.
    private let container = AppContainer.live
    
    /// Defines the scenes displayed by the application.
    ///
    /// WindowGroup creates the main application window
    /// and displays the root ContentView.
    var body: some Scene {
        WindowGroup {
            
            // Create ContentView and inject its UserViewModel.
            // The view model receives dependencies from AppContainer.
            ContentView(viewModel: container.makeUserViewModel())
        }
    }
}
