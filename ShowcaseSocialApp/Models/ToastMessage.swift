//
//  ToastMessage.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import Foundation

struct ToastMessage: Identifiable, Equatable {
    let id = UUID()
    let type: ToastType
    let title: String
    let message: String?
    let duration: TimeInterval

    init(type: ToastType, title: String, message: String? = nil, duration: TimeInterval = 3.0) {
        self.type = type
        self.title = title
        self.message = message
        self.duration = duration
    }

    static func == (lhs: ToastMessage, rhs: ToastMessage) -> Bool {
        lhs.id == rhs.id
    }

    static func error(_ title: String, message: String? = nil) -> ToastMessage {
        ToastMessage(type: .error, title: title, message: message)
    }

    static func success(_ title: String, message: String? = nil) -> ToastMessage {
        ToastMessage(type: .success, title: title, message: message)
    }

    static func warning(_ title: String, message: String? = nil) -> ToastMessage {
        ToastMessage(type: .warning, title: title, message: message)
    }

    static func info(_ title: String, message: String? = nil) -> ToastMessage {
        ToastMessage(type: .info, title: title, message: message)
    }
}
