//
//  CustomTextField.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import SwiftUI

struct CoffeeTextField: View {
    let type: TextFieldType
    @Binding var text: String

    @State private var isSecure: Bool = true
    @FocusState private var isFocused: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            background

            floatingLabel
                .padding(.horizontal, 4)
                .offset(x: 12, y: labelYOffset)

            HStack(spacing: 0) {
                textInput
                    .padding(16) // TODO: clean these up later

                eyeButton
                    .padding(.trailing, 16)
            }
        }
        .padding(.top, 24)
        .animation(.easeInOut(duration: 0.2), value: isFocused)
    }
}

// MARK: Views

private extension CoffeeTextField {
    var background: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.textFieldBackground)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .coffeeStroke(lineWidth: 1.5)
            )
            .frame(height: 56)
    }

    var floatingLabel: some View {
        Text(type.placeholder)
            .font(labelFont)
            .foregroundColor(labelColor)
            .animation(.easeInOut(duration: 0.2), value: isActive)
    }

    var textInput: some View {
        Group {
            if type.isSecured && isSecure {
                SecureField("", text: $text)
            } else {
                TextField("", text: $text)
            }
        }
        .keyboardType(type.keyboardType)
        .textContentType(type.textContentType)
        .textInputAutocapitalization(type.autocapitalisation)
        .disableAutocorrection(true)
        .focused($isFocused)
        .font(.placeholder)
        .foregroundStyle(Color.textFieldText)
        .tint(.textFieldTint)
    }

    var eyeButton: some View {
        Button {
            isSecure.toggle()
        } label: {
            Image(systemName: isSecure ? "eye.slash" : "eye")
        }
        .circularButton(size: .small, isActive: !isSecure, isLoading: false)
        .opacity(type.isSecured ? 1 : 0)
    }
}

// MARK: Computed properties

private extension CoffeeTextField {
    var isActive: Bool {
        isFocused || !text.isEmpty
    }

    var labelColor: Color {
        if isFocused {
            return .activeBackground
        } else if isActive {
            return .secondaryText
        } else {
            return .mutedText
        }
    }

    var labelFont: Font {
        isActive ? .fieldLabel : .placeholder
    }

    var labelYOffset: CGFloat {
        isActive ? -20 : 16
    }
}

#Preview {
    VStack(spacing: 8) {
        CoffeeTextField(type: .email, text: .constant(""))
        CoffeeTextField(type: .password, text: .constant("Password123"))
        CoffeeTextField(type: .firstName, text: .constant(""))
        CoffeeTextField(type: .lastName, text: .constant("Doe"))
    }
    .padding()
    .background(Color.primaryBackground)
}
