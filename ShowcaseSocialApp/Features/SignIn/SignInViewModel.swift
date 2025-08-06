//
//  SignInViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

@MainActor
final class SignInViewModel: ObservableObject {
    typealias Services = HasAuthService

    @Published var email: String = "" // "emma.latte@beanmail.com"
    @Published var password: String = "" // "SecretPassword1"
    @Published var isLoading = false
    @Published var toastMessage: ToastMessage?

    var isFormValid: Bool {
        !email.isEmpty && !password.isEmpty
    }

    private let services: Services

    init(services: Services) {
        self.services = services
    }

    func signIn() async {
        isLoading = true
        toastMessage = nil

        do {
            try await services.authService.login(email: email, password: password)
        } catch {
            toastMessage = .error("Sign In Failed", message: error.localizedDescription)
        }

        isLoading = false
    }
}
