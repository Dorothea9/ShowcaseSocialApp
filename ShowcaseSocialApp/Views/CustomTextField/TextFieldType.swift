//
//  TextFieldType.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import SwiftUI

enum TextFieldType {
    case email,
         firstName,
         lastName,
         password

    var placeholder: String {
        switch self {
        case .email:
            "Email"
        case .firstName:
            "First name"
        case .lastName:
            "Last name"
        case .password:
            "Password"
        }
    }

    var isSecured: Bool {
        switch self {
        case .password:
            true
        default:
            false
        }
    }

    var keyboardType: UIKeyboardType {
        switch self {
        case .email:
            .emailAddress
        default:
            .default
        }
    }

    var textContentType: UITextContentType? {
        switch self {
        case .email:
            .emailAddress
        case .firstName:
            .givenName
        case .lastName:
            .familyName
        case .password:
            .password
        }
    }

    var autocapitalisation: TextInputAutocapitalization {
        switch self {
        case .email:
            .never
        case .firstName, .lastName:
            .words
        case .password:
            .never
        }
    }
}
