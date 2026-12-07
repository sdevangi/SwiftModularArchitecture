//
//  LoadingView.swift
//  DesignSystem
//
//  Created by Devangi Shah on 12/3/26.
//

import SwiftUI

/// Displays a reusable loading indicator.
///
/// Can be used whenever the application
/// performs an asynchronous operation.
///
public struct LoadingView: View {
    
    /// Message displayed below the progress indicator.
    private let message: String
    
    /// Creates a loading view.
   ///
   /// - Parameter message: Loading message.
   ///   Defaults to "Loading...".
    public init(message: String = "Loading...") {
        self.message = message
    }
    
    public var body: some View {
        VStack(spacing: 12) {
            // Display the system progress indicator.
            ProgressView()
            
            // Display the loading message.
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }.frame(maxWidth: .infinity,minHeight: 120)
    }
}
