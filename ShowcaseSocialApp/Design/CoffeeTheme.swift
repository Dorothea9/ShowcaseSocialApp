//
//  CoffeeTheme.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import SwiftUI

struct CoffeeTheme {

    // MARK: - Primary Coffee Colors

    /// #4D2614
    static let espresso = Color(red: 0.3, green: 0.15, blue: 0.08)

    /// #66331A
    static let darkRoast = Color(red: 0.4, green: 0.2, blue: 0.1)

    /// #994D26
    static let mediumRoast = Color(red: 0.6, green: 0.3, blue: 0.15)

    /// #BF9F80
    static let lightRoast = Color(red: 191.0/255.0, green: 160.0/255.0, blue: 128.0/255.0)

    // MARK: - Background Colors

    /// #F2EDE0
    static let latte = Color(red: 0.95, green: 0.93, blue: 0.88)

    /// #FAF7F2
    static let cream = Color(red: 0.98, green: 0.97, blue: 0.95)

    /// #FFFFFF
    static let milk = Color.white

    // MARK: - Accent Colors

    /// #CC3333
    static let cherryRed = Color(red: 0.8, green: 0.2, blue: 0.2)

    // MARK: - Toast Colors

    /// Success colors
    /// #008000
    static let successGreen = Color(red: 0.0, green: 0.5, blue: 0.0)
    /// #E6F7E6
    static let successBackground = Color(red: 0.9, green: 0.95, blue: 0.9)
    /// #006600
    static let successText = Color(red: 0.0, green: 0.4, blue: 0.0)

    /// Info colors
    /// #007AFF
    static let infoBlue = Color(red: 0.0, green: 0.48, blue: 1.0)
    /// #E6F2FF
    static let infoBackground = Color(red: 0.9, green: 0.95, blue: 1.0)
    /// #006199
    static let infoText = Color(red: 0.0, green: 0.38, blue: 0.8)

    /// Warning colors
    /// #FF9500
    static let warningOrange = Color(red: 1.0, green: 0.58, blue: 0.0)
    /// #FFF2E6
    static let warningBackground = Color(red: 1.0, green: 0.95, blue: 0.9)
    /// #CC7500
    static let warningText = Color(red: 0.8, green: 0.46, blue: 0.0)

    /// Error colors
    /// #FAE6E6
    static let errorBackground = Color(red: 0.98, green: 0.9, blue: 0.9)
    /// #A32929
    static let errorText = Color(red: 0.64, green: 0.16, blue: 0.16)

    /// Disabled text - lighter version of darkRoast (40% opacity equivalent)
    /// #C2ADA3
    static let disabledText = Color(red: 0.76, green: 0.68, blue: 0.64)

    /// Shadow color - lighter version of darkRoast (15% opacity equivalent)
    /// #E8E0DC
    static let shadow = Color(red: 0.91, green: 0.88, blue: 0.86)

    // MARK: - Semantic Colors

    static let primaryText = espresso

    static let secondaryText = darkRoast

    static let mutedText = lightRoast

    static let primaryBackground = latte

    static let secondaryBackground = milk

    static let tertiaryBackground = cream

    static let activeBackground = mediumRoast

    static let error = cherryRed

    // MARK: - Button State Colors

    struct Button {
        static let lightBackground = cream

        static let darkBackground = mediumRoast

        /// #C2ADA3
        static let lightForeground = Color(red: 0.76, green: 0.68, blue: 0.64)

        static let darkForeground = Color.white

        /// Default button foreground
        static let defaultForeground = darkRoast
    }
}

// MARK: - Convenience Extensions

extension Color {
    // Text Colors
    static let primaryText = CoffeeTheme.primaryText
    static let secondaryText = CoffeeTheme.secondaryText
    static let mutedText = CoffeeTheme.mutedText
    static let disabledText = CoffeeTheme.disabledText

    // Background Colors
    static let primaryBackground = CoffeeTheme.primaryBackground
    static let secondaryBackground = CoffeeTheme.secondaryBackground
    static let tertiaryBackground = CoffeeTheme.tertiaryBackground
    static let activeBackground = CoffeeTheme.activeBackground

    // Text Field Colors
    static let textFieldText = CoffeeTheme.darkRoast
    static let textFieldTint = CoffeeTheme.mediumRoast
    static let textFieldBackground = CoffeeTheme.secondaryBackground
    static let textFieldTitle = CoffeeTheme.secondaryText
    static let textFieldPlaceholder = CoffeeTheme.mutedText

    // Utility Colors
    static let error = CoffeeTheme.error
    static let shadow = CoffeeTheme.shadow
}
