//
//  UserAPIService.swift
//  Networking
//
//  Created by Devangi Shah on 12/3/26.
//

import Foundation
import AppCore

/// Provides user-related API operations.
///
/// Responsible for communicating with the user endpoint
/// through the injected API client.
public struct UserAPIService: Sendable{
    
    /// API client used to execute HTTP requests.
    private let client : any APIClientProtocol
    
    /// Endpoint used to retrieve the user list.
    private let endPoint = URL(string: "https://jsonplaceholder.typicode.com/users")!
    
    /// Creates a user API service.
    ///
    /// - Parameter client: API client dependency injected
    ///   for performing network requests.
    public init(client: any APIClientProtocol) {
        self.client = client
    }
    
    /// Fetches users from the remote API.
    ///
    /// - Returns: An array of decoded User objects.
    /// - Throws: An error if the API request or decoding fails.
    public func fetchUsers() async throws -> [User]{
        
        // Request the user list and decode the JSON response.
        try await client.get([User].self, from: endPoint)
    }
}
