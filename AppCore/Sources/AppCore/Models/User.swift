//
//  User.swift
//  AppCore
//
//  Created by Devangi Shah on 12/2/26.
//

import Foundation

/// Represents a user in the application.
///
/// This model is shared across application modules such as
/// Networking, Persistence, and the main application.
///
/// Conforms to:
/// - Codable: Supports JSON encoding and decoding.
/// - Identifiable: Provides a unique identifier for SwiftUI.
/// - Equatable: Supports comparing user instances.
/// - Sendable: Allows safe transfer across concurrency boundaries.
///
public struct User: Codable,Identifiable,Sendable,Equatable{
    
    /// Unique identifier assigned to the user.
    public let id: Int
    
    /// Full name of the user.
    public let name: String
    
    /// Username associated with the user account.
    public let username : String
    
    /// Email address of the user.
    public let email: String
    
    
    /// Creates a new User instance.
    ///
    /// - Parameters:
    ///   - id: Unique user identifier.
    ///   - name: Full name of the user.
    ///   - username: User's account username.
    ///   - email: User's email address.
    public init(id: Int, name: String, username: String, email: String) {
        self.id = id
        self.name = name
        self.username = username
        self.email = email
    }
}
