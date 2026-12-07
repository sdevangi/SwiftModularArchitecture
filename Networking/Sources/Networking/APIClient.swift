//
//  APIClient.swift
//  Networking
//
//  Created by Devangi Shah on 12/3/26.
//

import Foundation
import AppCore

/// Defines the contract for performing API requests.
///
/// Provides a reusable networking interface that supports
/// different response types through generic decoding.
///
/// Conforming types must support safe concurrent usage.
public protocol APIClientProtocol: Sendable{
    
    /// Performs an HTTP GET request and decodes the response.
    ///
    /// - Parameters:
    ///   - type: Expected Decodable response type.
    ///   - url: Endpoint URL for the API request.
    ///
    /// - Returns: A decoded response object.
    /// - Throws: An error if the request, HTTP response,
    ///   or decoding operation fails.
    func get<Response: Decodable & Sendable>(_ type : Response.Type, from url : URL) async throws -> Response
}

/// Actor-based implementation of the API client.
///
/// Uses actor isolation to protect the networking client's
/// shared state and supports concurrent asynchronous requests.

public actor APIClient: APIClientProtocol{
   
    /// URLSession instance used to perform network requests.
    public let session: URLSession
    
    /// Creates an API client.
    ///
    /// - Parameter session: URLSession used for networking.
    ///   Defaults to the shared URLSession instance.
    public init(session: URLSession = .shared) {
        self.session = session
    }

    
    /// Executes an HTTP GET request.
    ///
    /// Validates the HTTP response and decodes the received data
    /// into the requested response type.
    ///
    /// - Parameters:
    ///   - type: Expected response model type.
    ///   - url: API endpoint URL.
    ///
    /// - Returns: Decoded response object.
    /// - Throws: AppError for invalid responses, unsuccessful
    ///   HTTP status codes, or decoding failures.
    public func get<Response: Decodable & Sendable>(_ type : Response.Type, from url : URL) async throws -> Response {
        
        // Create an HTTP GET request.
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        // Specify that the API response should be JSON.
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        // Execute the request asynchronously.
        let (data,response) = try await session.data(for: request)
        
        // Validate the HTTP response.
        guard let httpResponse = response as? HTTPURLResponse else{
            throw AppError.invalidResponse
        }
        
        // Validate the HTTP status code.
        guard (200..<300).contains(httpResponse.statusCode) else{
            throw AppError.httpStatus(httpResponse.statusCode)
        }
        
        // Decode the JSON response into the requested model.
        do{
            return try JSONDecoder().decode(type, from: data)
        }catch{
            throw AppError.decoding
        }
        
    }
    
}
