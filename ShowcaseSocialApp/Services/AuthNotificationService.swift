//
//  AuthNotificationService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 03/08/2025.
//

import Foundation

extension Notification.Name {
    static let authStateChanged = Notification.Name("authStateChanged")
}

enum AuthState: Sendable {
    case loggedIn
    case loggedOut
    case refreshTokenExpired
}

struct AuthStateNotification {
    static let stateKey = "authState"
}

protocol HasAuthNotificationService: Sendable {
    var authNotificationService: AuthNotificationServiceable { get }
}

protocol AuthNotificationServiceable: Sendable {
    func postAuthStateChange(_ state: AuthState) async
}

final class AuthNotificationService: AuthNotificationServiceable {
    init() {}

    func postAuthStateChange(_ state: AuthState) async {
        await MainActor.run {
            NotificationCenter.default.post(
                name: .authStateChanged,
                object: nil,
                userInfo: [AuthStateNotification.stateKey: state]
            )
        }
    }
}
