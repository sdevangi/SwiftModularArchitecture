//
//  UserAPIServiceTests.swift
//  Networking
//
//  Created by Devangi Shah on 12/3/26.
//

import Foundation
import AppCore
import XCTest

@testable import Networking


/// Mock implementation of APIClientProtocol.
///
/// Returns predefined JSON data instead of performing
/// actual network requests.
private struct MockAPIClient: APIClientProtocol{
    
    /// JSON response data used by the mock client.
    let data : Data
    
    /// Decodes the predefined response into the requested type.
    ///
    /// - Parameters:
    ///   - type: Expected response model type.
    ///   - url: API endpoint URL.
    ///
    /// - Returns: Decoded mock response.
    func get<Response: Decodable & Sendable>(_ type: Response.Type, from url: URL) async throws -> Response{
        try JSONDecoder().decode(type, from: data)
    }
}

/// Unit tests for UserAPIService.
final class UserAPIServiceTests: XCTestCase{
    
    /// Verifies that the user API response is decoded correctly.
    func testFetchUserDecodeResponse() async throws{
        
        // Arrange: Prepare sample JSON response.
        let json = """
           [
               {
                   "id": 1,
                   "name": "John",
                   "username": "john",
                   "email": "john@example.com"
               }
           ]
           """
        // Create mock API client with sample data.
        let mockClient = MockAPIClient(
               data: Data(json.utf8)
           )

        // Inject the mock dependency into the service.
        let service = UserAPIService(client: mockClient)

        // Act: Fetch users from the service.
        let users = try await service.fetchUsers()

        // Assert: Verify the decoded response.
        XCTAssertEqual(users.count, 1)
        XCTAssertEqual(users.first?.name, "John")
        XCTAssertEqual(users.first?.email, "john@example.com")
    }
    
}
