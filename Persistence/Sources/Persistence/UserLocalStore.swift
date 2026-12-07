//
//  UserLocalStore.swift
//  Persistence
//
//  Created by Devangi Shah on 12/3/26.
//

import Foundation
import AppCore


/// An actor responsible for saving, loading, and deleting users locally.
///
/// UserDefaults stores the encoded user array as Data.
/// Actor isolation protects access to the persistence operations.
public actor UserLocalStore{
    
    private let defaults: UserDefaults
    private let storageKey = "saved_users"
    
    /// Creates a local user store.
    ///
    /// - Parameter suiteName: An optional UserDefaults suite name.
    ///   Use a separate suite in tests to isolate stored data.
    public init(suiteName: String? = nil) {
        if let suiteName, let suiteDefaults = UserDefaults(suiteName: suiteName) {
           self.defaults = suiteDefaults
       } else {
           self.defaults = .standard
       }
    }
    
    /// Saves users to local storage.
    ///
    /// - Parameter users: Users to encode and save.
    public func save(users: [User]) throws{
        do {
            let data = try JSONEncoder().encode(users)
            defaults.set(data, forKey: storageKey)
        } catch{
            throw AppError.persistence
        }
    }
    
    /// Loads previously saved users.
    ///
    /// Returns an empty array if no users have been saved.
    public func load() throws -> [User]{
        guard let data = defaults.data(forKey: storageKey) else{
            return []
        }
        do {
            return try JSONDecoder().decode([User].self, from: data)
        }catch{
           throw AppError.persistence
        }
    }
    
    /// Deletes all saved users.
    public func deleteAll() {
        defaults.removeObject(forKey: storageKey)
    }
    
}
