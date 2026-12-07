//
//  AppColors.swift
//  DesignSystem
//
//  Created by Devangi Shah on 12/3/26.
//

import SwiftUI

/// Provides centralized colors for the application.
///
/// Keeps the app's visual appearance consistent
/// across different screens and reusable components.
///
public enum AppColors{
    
    /// Primary accent color used throughout the application.
    public static let accent = Color.accentColor
    
    /// Main grouped background color.
    public static let background = Color(
            red: 0.95,
            green: 0.95,
            blue: 0.97
    )
    
    /// Background color used for cards and secondary surfaces.
    public static let cardBackground = Color(
           red: 1.0,
           green: 1.0,
           blue: 1.0
    )
}
