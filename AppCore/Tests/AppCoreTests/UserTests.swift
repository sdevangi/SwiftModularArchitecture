//
//  UserTests.swift
//  AppCore
//
//  Created by Devangi Shah on 12/2/26.
//

import XCTest
@testable import AppCore

/// Contains unit tests for the User model.
final class UserTests: XCTestCase{
    
    /// Verifies that a User instance is initialized correctly.
    func testUserInitialization(){
        
        // Arrange: Create a sample user.
        let user = User(id: 1, name: "Jordan", username: "jordan", email: "jordan@test.com")
        
        // Assert: Verify all initialized properties.
        XCTAssertEqual(user.id, 1)
        XCTAssertEqual(user.name, "Jordan")
        XCTAssertEqual(user.username, "jordan")
        XCTAssertEqual(user.email, "jordan@test.com")
    }
}
