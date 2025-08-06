//
//  ToastType.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import SwiftUI

enum ToastType {
    case success
    case info
    case warning
    case error

    var backgroundColor: Color {
        switch self {
        case .success: return CoffeeTheme.successBackground
        case .info: return CoffeeTheme.infoBackground
        case .warning: return CoffeeTheme.warningBackground
        case .error: return CoffeeTheme.errorBackground
        }
    }

    var borderColor: Color {
        switch self {
        case .success: return CoffeeTheme.successGreen
        case .info: return CoffeeTheme.infoBlue
        case .warning: return CoffeeTheme.warningOrange
        case .error: return CoffeeTheme.cherryRed
        }
    }

    var textColor: Color {
        switch self {
        case .success: return CoffeeTheme.successGreen
        case .info: return CoffeeTheme.infoBlue
        case .warning: return CoffeeTheme.warningOrange
        case .error: return CoffeeTheme.cherryRed
        }
    }

    var secondaryTextColor: Color {
        switch self {
        case .success: return CoffeeTheme.successText
        case .info: return CoffeeTheme.infoText
        case .warning: return CoffeeTheme.warningText
        case .error: return CoffeeTheme.errorText
        }
    }
}
