//
//  UserLocalStoreTests.swift
//  Persistence
//
//  Created by Devangi Shah on 12/3/26.
//

import XCTest
import Foundation
import AppCore

@testable import Persistence


/// Unit tests for the UserLocalStore actor.
///
/// These tests verify local persistence operations, including
/// saving, loading, handling empty storage, and deleting users.
///
/// Each test uses a unique UserDefaults suite to avoid
/// interference between test cases.
///
final class UserLocalStoreTests: XCTestCase {

    /// Verifies that users can be saved and retrieved successfully.
    ///
    /// This test:
    /// 1. Creates an isolated UserDefaults suite.
    /// 2. Saves a sample user.
    /// 3. Loads the saved users.
    /// 4. Verifies the retrieved user information.
    ///
    func testSaveAndLoadUsers() async throws {
            let suiteName = "PersistenceTests.\(UUID().uuidString)"
            let store = UserLocalStore(suiteName: suiteName)

            let user = User(
                id: 1,
                name: "John",
                username: "john",
                email: "john@example.com"
            )

        try await store.save(users: [user])

        let loadedUsers = try await store.load()

        XCTAssertEqual(loadedUsers.count, 1)
        XCTAssertEqual(loadedUsers.first?.name, "John")
        XCTAssertEqual(loadedUsers.first?.email, "john@example.com")

        UserDefaults(suiteName: suiteName)?
            .removePersistentDomain(forName: suiteName)
    }

    /// Verifies that loading users from empty storage returns an empty array.
    ///
    /// This test ensures that the store handles missing saved data
    /// without throwing an error.
    func testLoadReturnsEmptyArrayWhenNoUsersExist() async throws {
        let suiteName = "PersistenceTests.\(UUID().uuidString)"
        let store = UserLocalStore(suiteName: suiteName)

        let users = try await store.load()

        XCTAssertTrue(users.isEmpty)

        UserDefaults(suiteName: suiteName)?
            .removePersistentDomain(forName: suiteName)
    }

    /// Verifies that deleting users removes previously saved data.
   ///
   /// This test:
   /// 1. Saves a sample user.
   /// 2. Deletes all saved users.
   /// 3. Loads the data again.
   /// 4. Verifies that the result is empty.
    func testDeleteAllRemovesSavedUsers() async throws {
        let suiteName = "PersistenceTests.\(UUID().uuidString)"
        let store = UserLocalStore(suiteName: suiteName)

        let user = User(
            id: 1,
            name: "John",
            username: "john",
            email: "john@example.com"
        )

        try await store.save(users: [user])
        await store.deleteAll()

        let users = try await store.load()

        XCTAssertTrue(users.isEmpty)

        UserDefaults(suiteName: suiteName)?
            .removePersistentDomain(forName: suiteName)
    }
}
