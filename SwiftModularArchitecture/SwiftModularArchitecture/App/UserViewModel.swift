//
//  UserViewModel.swift
//  SwiftModularArchitecture
//
//  Created by Devangi Shah on 12/2/26.
//

import Foundation
import Observation
import AppCore
import Persistence

/// This class follows the MVVM architecture pattern.
@MainActor
@Observable


/// ViewModel responsible for managing user data and presentation state.
///
/// `UserViewModel` coordinates between the remote user repository
/// and local persistence store.
///
/// It handles:
/// - Fetching users from the remote API.
/// - Saving fetched users locally.
/// - Managing loading, success, and failure states.
/// - Cancelling ongoing asynchronous operations.
final class UserViewModel {

    /// Represents the different states of the user loading process.
    enum State: Equatable {

        /// No loading operation is currently running.
        case idle

        /// Users are currently being fetched or saved.
        case loading

        /// Users have been successfully loaded.
        case loaded

        /// Loading failed with a descriptive error message.
        case failed(String)
    }

    /// The list of users retrieved from the repository.
    ///
    /// Private setter ensures that users can only be modified
    /// internally by the ViewModel.
    private(set) var users: [User] = []

    /// Current state of the user loading operation.
    ///
    /// SwiftUI views can observe this property to update the UI.
    private(set) var state: State = .idle

    /// Repository responsible for fetching remote user data.
    private let repository: any UserRepository

    /// Local storage responsible for saving user data.
    private let localStore: UserLocalStore

    /// Reference to the currently running asynchronous task.
    ///
    /// Used to cancel an ongoing user loading operation.
    private var loadTask: Task<Void, Never>?

    /// Initializes the UserViewModel with its required dependencies.
    ///
    /// - Parameters:
    ///   - repository: An implementation of UserRepository.
    ///   - localStore: The local user persistence service.
    init(
        repository: any UserRepository,
        localStore: UserLocalStore
    ) {
        self.repository = repository
        self.localStore = localStore
    }

    /// Fetches users from the remote API and saves them locally.
    ///
    /// The method:
    /// 1. Cancels any previously running task.
    /// 2. Updates the state to loading.
    /// 3. Fetches users asynchronously.
    /// 4. Checks for task cancellation.
    /// 5. Saves fetched users to local storage.
    /// 6. Updates the users list and loading state.
    ///
    /// If an error occurs, the state changes to failed.
    func loadUsers() {

        // Cancel the previous request, if one exists.
        loadTask?.cancel()

        // Inform the UI that loading has started.
        state = .loading

        // Start a new asynchronous task.
        loadTask = Task {

            do {
                // Fetch users from the remote repository.
                let fetchedUsers = try await repository.fetchUsers()

                // Stop processing if the task was cancelled.
                try Task.checkCancellation()

                // Save the fetched users to local storage.
                try await localStore.save(users: fetchedUsers)

                // Update the ViewModel with fetched data.
                users = fetchedUsers

                // Notify the UI that loading completed successfully.
                state = .loaded

            } catch is CancellationError {

                // Reset the state when the task is cancelled.
                state = .idle

            } catch {

                // Publish the error message to the UI.
                state = .failed(error.localizedDescription)
            }
        }
    }

    /// Cancels the currently running user loading operation.
    ///
    /// Cancels the asynchronous task, clears its reference,
    /// and resets the ViewModel state to idle.
    func cancelLoading() {

        // Request cancellation of the active task.
        loadTask?.cancel()

        // Release the stored task reference.
        loadTask = nil

        // Reset the UI state.
        state = .idle
    }
}
