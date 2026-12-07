//
//  AppError.swift
//  AppCore
//
//  Created by Devangi Shah on 12/2/26.
//

import Foundation


/// Defines common application-level errors.
///
/// Centralizes errors that may occur across different
/// modules such as Networking and Persistence.
///
public enum AppError: Error,Equatable,Sendable{
    
    /// The server response is missing or invalid.
    case invalidResponse
    
    /// The server returned an unsuccessful HTTP status code.
    ///
    /// - Parameter code: The HTTP status code.
    case httpStatus(Int)
    
    /// The response data could not be decoded.
    case decoding
    
    /// A local data storage operation failed.
    case persistence
    
    /// Represents a custom application error message.
    ///
    /// - Parameter message: Description of the error.
    case message(String)
}
