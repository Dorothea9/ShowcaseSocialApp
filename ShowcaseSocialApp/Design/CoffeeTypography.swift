//
//  CoffeeTypography.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import SwiftUI

struct CoffeeTypography {

    // MARK: - Display Fonts

    static let displayLarge = Font.system(size: 28, weight: .bold)
    static let displayMedium = Font.system(size: 24, weight: .bold)
    static let displaySmall = Font.system(size: 20, weight: .bold)

    // MARK: - Body Fonts

    static let bodyLarge = Font.system(size: 18, weight: .regular)
    static let bodyMedium = Font.system(size: 16, weight: .regular)
    static let bodySmall = Font.system(size: 14, weight: .regular)

    // MARK: - Label Fonts

    static let labelLarge = Font.system(size: 16, weight: .semibold)
    static let labelMedium = Font.system(size: 14, weight: .semibold)

    // MARK: - Caption Fonts

    static let captionLarge = Font.system(size: 14, weight: .regular)
    static let captionMedium = Font.system(size: 12, weight: .regular)

    // MARK: - Semantic Typography

    static let pageTitle = displayLarge
    static let modalTitle = displaySmall
    static let cardTitle = bodyLarge
    static let buttonPrimary = labelLarge
    static let buttonSecondary = labelMedium
    static let fieldLabel = labelMedium
    static let postContent = bodyMedium
    static let username = bodyMedium
    static let metadata = captionLarge
    static let helperText = captionMedium
    static let counter = captionMedium
    static let errorText = bodyMedium
    static let caption = bodySmall
    static let placeholder = bodyMedium
}

// MARK: - Extensions

extension Font {
    static let pageTitle = CoffeeTypography.pageTitle
    static let pageSubtitle = CoffeeTypography.displayMedium
    static let modalTitle = CoffeeTypography.modalTitle
    static let cardTitle = CoffeeTypography.cardTitle
    static let buttonPrimary = CoffeeTypography.buttonPrimary
    static let buttonSecondary = CoffeeTypography.buttonSecondary
    static let fieldLabel = CoffeeTypography.fieldLabel
    static let postContent = CoffeeTypography.postContent
    static let username = CoffeeTypography.username
    static let metadata = CoffeeTypography.metadata
    static let helperText = CoffeeTypography.helperText
    static let counter = CoffeeTypography.counter
    static let errorText = CoffeeTypography.errorText
    static let errorSubtext = CoffeeTypography.caption
    static let placeholder = CoffeeTypography.placeholder
}
