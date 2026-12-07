//
//  UserRepository.swift
//  AppCore
//
//  Created by Devangi Shah on 12/2/26.
//

import Foundation

/// Defines the contract for accessing user data.
///
/// Concrete implementations can retrieve users from remote APIs,
/// local databases, or other data sources.
///
/// Conforming types must support safe transfer across
/// concurrency boundaries.

public protocol UserRepository: Sendable{
    
    /// Fetches the list of users asynchronously.
    ///
    /// - Returns: An array of User objects.
    /// - Throws: An error if fetching user data fails.
    func fetchUsers() async throws -> [User]
}
