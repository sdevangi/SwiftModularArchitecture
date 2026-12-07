//
//  ContentView.swift
//  SwiftModularArchitecture
//
//  Created by Devangi Shah on 12/2/26.
//

import SwiftUI
import DesignSystem
import AppCore

/// Main screen of the SwiftModularArchitecture application.
///
/// Displays user information and handles different UI states
/// through the injected UserViewModel.
struct ContentView: View {

    /// Observable view model that manages user data and UI state.
    @State private var viewModel: UserViewModel

    /// Initializes the view with an injected UserViewModel.
    ///
    /// - Parameter viewModel: The view model responsible for user operations.
    init(viewModel: UserViewModel) {
        self.viewModel = viewModel
    }

    /// Defines the main application interface.
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                // Display user loading controls.
                controls

                // Update the interface based on the current view model state.
                switch viewModel.state {

                case .idle:
                    ContentUnavailableView(
                        "No users loaded",
                        systemImage: "person.3",
                        description: Text(
                            "Load users from the demo API or local storage."
                        )
                    )

                case .loading:
                    // Show loading progress and cancellation option.
                    LoadingView(message: "Loading users...")

                    Button("Cancel", role: .cancel) {
                        viewModel.cancelLoading()
                    }

                case .loaded:
                    // Display users if available; otherwise show an empty state.
                    if viewModel.users.isEmpty {
                        ContentUnavailableView(
                            "No saved users",
                            systemImage: "tray"
                        )
                    } else {
                        userList
                    }

                case .failed(let message):
                    // Display the error and provide a retry option.
                    ContentUnavailableView(
                        "Something went wrong",
                        systemImage: "exclamationmark.triangle",
                        description: Text(message)
                    )

                    PrimaryButton(title: "Try again") {
                        viewModel.loadUsers()
                    }
                }

                Spacer(minLength: 0)
            }
            .padding()
            .background(AppColors.background)
            .navigationTitle("Modular Architecture")
        }
    }
}

// MARK: - ContentView Components

/// Contains reusable UI components used by ContentView.
private extension ContentView {

    /// Displays buttons for loading user information.
    ///
    /// Both buttons are disabled while a loading operation is active.
    var controls: some View {
        VStack(spacing: 10) {

            // Load users from the API.
            PrimaryButton(title: "Load users from API") {
                viewModel.loadUsers()
            }
            .disabled(viewModel.state == .loading)

            // Currently calls the same loading method.
            Button("Load saved users") {
                viewModel.loadUsers()
            }
            .disabled(viewModel.state == .loading)
        }
    }

    /// Displays the list of users.
    ///
    /// Each row contains the user's name, email, and username.
    var userList: some View {
        List(viewModel.users) { user in
            VStack(alignment: .leading, spacing: 4) {

                // Display the user's name.
                Text(user.name)
                    .font(.headline)

                // Display the user's email address.
                Text(user.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                // Display the user's username.
                Text("@\(user.username)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)
        }
        .listStyle(.insetGrouped)
    }
}


