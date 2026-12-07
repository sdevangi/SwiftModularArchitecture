//
//  RemoteUserRepository.swift
//  Networking
//
//  Created by Devangi Shah on 12/3/26.
//

import AppCore

/// Remote implementation of the UserRepository protocol.
///
/// Retrieves user information from a remote API through
/// UserAPIService.
///
/// This implementation separates data access logic from
/// the application and presentation layers.

public struct RemoteUserRepository : UserRepository{
    
    /// Service responsible for user-related API operations.
    private let service : UserAPIService
    
    /// Creates a remote user repository.
    ///
    /// - Parameter service: User API service dependency.
    public init(service: UserAPIService) {
        self.service = service
    }
    
    /// Fetches users from the remote data source.
   ///
   /// - Returns: An array of User objects.
   /// - Throws: An error if the remote request fails.
    public func fetchUsers() async throws -> [User] {
        
        // Delegate user fetching to the API service.
        try await service.fetchUsers()
    }
}
