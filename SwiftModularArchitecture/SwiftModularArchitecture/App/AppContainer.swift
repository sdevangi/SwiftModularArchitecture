//
//  AppContainer.swift
//  SwiftModularArchitecture
//
//  Created by Devangi Shah on 12/2/26.
//
import AppCore
import Networking
import Persistence

/// The dependency container for the application.
///
/// AppContainer creates and manages the dependencies required
/// by the application, following Dependency Injection principles.
struct AppContainer {

    /// Repository responsible for fetching user data.
    ///
    /// Uses the UserRepository protocol so the app depends on
    /// an abstraction rather than a concrete implementation.
    let userRepository: any UserRepository

    /// Local storage responsible for saving and loading users.
    let userLocalStore: UserLocalStore

    /// Creates the live dependency container.
    ///
    /// This property configures the real networking and persistence
    /// implementations used by the application.
    static var live: AppContainer {

        // Create the actor-based API client for network requests.
        let apiClient = APIClient()

        // Create the service responsible for communicating with
        // the users API.
        let apiService = UserAPIService(client: apiClient)

        // Connect the API service to the repository implementation.
        let repository = RemoteUserRepository(service: apiService)

        // Return the container with all required dependencies.
        return AppContainer(
            userRepository: repository,
            userLocalStore: UserLocalStore()
        )
    }

    /// Creates a UserViewModel with its required dependencies.
    ///
    /// - Returns: A configured UserViewModel instance.
    ///
    /// The view model receives its dependencies through
    /// initializer-based dependency injection.
    func makeUserViewModel() -> UserViewModel {

        // Inject the repository and local storage into the view model.
        UserViewModel(
            repository: userRepository,
            localStore: userLocalStore
        )
    }
}

