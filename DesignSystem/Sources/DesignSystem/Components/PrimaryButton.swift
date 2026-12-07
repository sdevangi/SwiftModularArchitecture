//
//  PrimaryButton.swift
//  DesignSystem
//
//  Created by Devangi Shah on 12/3/26.
//

import SwiftUI

/// A reusable primary action button.
///
/// Provides a consistent button appearance
/// throughout the application.
///
public struct PrimaryButton: View{

    /// Text displayed inside the button.
    private let title: String
    
    /// Action executed when the button is tapped.
    private let action: () -> Void
    
    /// Creates a primary button.
    ///
    /// - Parameters:
    ///   - title: Button title.
    ///   - action: Closure executed when tapped.
    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View{
        Button(action : action){
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
        }
        .buttonStyle(.borderedProminent)
    }
    
}
