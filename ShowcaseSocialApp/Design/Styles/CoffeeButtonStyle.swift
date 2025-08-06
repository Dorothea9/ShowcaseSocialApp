//
//  CoffeeButtonStyles.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import SwiftUI

struct CoffeeButtonStyle: ButtonStyle {
    let backgroundColor: Color
    let foregroundColor: Color
    let borderColor: Color?
    let font: Font
    let width: CGFloat?
    let height: CGFloat
    let cornerRadius: CGFloat
    let isEnabled: Bool
    let isLoading: Bool

    init(
        backgroundColor: Color = .activeBackground,
        foregroundColor: Color = .white,
        borderColor: Color? = nil,
        font: Font = .buttonPrimary,
        width: CGFloat? = nil,
        height: CGFloat = 50,
        cornerRadius: CGFloat = 12,
        isEnabled: Bool = true,
        isLoading: Bool = false
    ) {
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.borderColor = borderColor
        self.font = font
        self.width = width
        self.height = height
        self.cornerRadius = cornerRadius
        self.isEnabled = isEnabled
        self.isLoading = isLoading
    }

    init(
        circularSize: CircularButtonSize,
        backgroundColor: Color = .activeBackground,
        foregroundColor: Color = .white,
        borderColor: Color? = nil,
        isEnabled: Bool = true,
        isLoading: Bool = false
    ) {
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.borderColor = borderColor
        self.font = .system(size: circularSize.fontSize, weight: .medium)
        self.width = circularSize.size
        self.height = circularSize.size
        self.cornerRadius = circularSize.cornerRadius
        self.isEnabled = isEnabled
        self.isLoading = isLoading
    }

    func makeBody(configuration: Configuration) -> some View {
        ZStack {
            configuration.label
                .hidden(isLoading)
            ProgressView()
                .hidden(!isLoading)
        }
            .font(font)
            .foregroundColor(isDisabled ? .disabledText : foregroundColor)
            .frame(width: width, height: height)
            .frame(maxWidth: width == nil ? .infinity : nil)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(isDisabled ? .tertiaryBackground : backgroundColor)
                    .overlay(
                        borderColor.map { color in
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(isDisabled ? .disabledText : color, lineWidth: 1.5)
                        }
                    )
                    .shadow(
                        color: .shadow,
                        radius: configuration.isPressed ? 2 : 4,
                        x: 0,
                        y: configuration.isPressed ? 1 : 2
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(isDisabled ? 0.6 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
            .disabled(!isDisabled)
    }

    private var isDisabled: Bool {
        !isEnabled || isLoading
    }
}

// MARK: - Presets

extension CoffeeButtonStyle {
    enum CircularButtonSize {
        case large
        case normal
        case medium
        case small

        var size: CGFloat {
            switch self {
            case .large: 56
            case .normal: 48
            case .medium: 40
            case .small: 32
            }
        }

        var cornerRadius: CGFloat {
            size / 2.0
        }

        var fontSize: CGFloat {
            switch self {
            case .large: 20
            case .normal: 16
            case .medium: 16
            case .small: 14
            }
        }
    }

    // Standard button styles
    static let primary = CoffeeButtonStyle()

    static let secondary = CoffeeButtonStyle(
        backgroundColor: .clear,
        foregroundColor: .secondaryText,
        borderColor: .secondaryText
    )

    static let ternary = CoffeeButtonStyle(
        backgroundColor: .clear,
        foregroundColor: .secondaryText,
        font: .buttonSecondary,
        height: 44,
        cornerRadius: 8
    )

    static let destructive = CoffeeButtonStyle(
        backgroundColor: .error,
        foregroundColor: .white
    )

    // Circular button styles
    static func circularLight(size: CircularButtonSize, isOnLightBackground: Bool) -> CoffeeButtonStyle {
        CoffeeButtonStyle(
            circularSize: size,
            backgroundColor: isOnLightBackground ? CoffeeTheme.secondaryBackground : .tertiaryBackground,
            foregroundColor: .secondaryText
        )
    }

    static func circularDark(size: CircularButtonSize) -> CoffeeButtonStyle {
        CoffeeButtonStyle(
            circularSize: size,
            backgroundColor: .activeBackground,
            foregroundColor: .white
        )
    }

    // Dynamic styles
    static func dynamic(isEnabled: Bool, isLoading: Bool) -> CoffeeButtonStyle {
        CoffeeButtonStyle(isEnabled: isEnabled, isLoading: isLoading)
    }

    static func circularDynamic(size: CircularButtonSize, isActive: Bool, isLoading: Bool) -> CoffeeButtonStyle {
        isActive ? .circularDark(size: size) : CoffeeButtonStyle(
            circularSize: size,
            backgroundColor: .tertiaryBackground,
            foregroundColor: .secondaryText,
            isEnabled: false,
            isLoading: isLoading
        )
    }
}

// MARK: - View Extensions

extension View {
    func coffeeButton(style: CoffeeButtonStyle = .primary) -> some View {
        self.buttonStyle(style)
    }

    // Standard buttons
    func primaryButton(isEnabled: Bool, isLoading: Bool) -> some View {
        coffeeButton(style: .dynamic(isEnabled: isEnabled, isLoading: isLoading))
    }

    func secondaryButton() -> some View {
        coffeeButton(style: .secondary)
    }

    func ternaryButton() -> some View {
        coffeeButton(style: .ternary)
    }

    // Circular buttons
    func circularButton(style: CoffeeButtonStyle = .circularLight(size: .normal, isOnLightBackground: false)) -> some View {
        coffeeButton(style: style)
    }

    func circularButton(size: CoffeeButtonStyle.CircularButtonSize = .normal, isActive: Bool, isLoading: Bool) -> some View {
        coffeeButton(style: .circularDynamic(size: size, isActive: isActive, isLoading: isLoading))
    }
}
