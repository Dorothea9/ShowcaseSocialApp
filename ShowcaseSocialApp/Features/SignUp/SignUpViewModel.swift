//
//  SignUpViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import Foundation

@MainActor
final class SignUpViewModel: ObservableObject {
    typealias Services = HasAuthService

    @Published var email: String = ""
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var password: String = ""

    @Published var isLoading = false
    @Published var toastMessage: ToastMessage?

    var isFormValid: Bool {
        !email.isEmpty && !firstName.isEmpty && !lastName.isEmpty && !password.isEmpty
    }

    private let services: Services

    init(services: Services) {
        self.services = services
    }

    func signUp() async {
        isLoading = true
        toastMessage = nil

        do {
            try await services.authService.register(email: email, firstName: firstName, lastName: lastName, password: password)
        } catch {
            toastMessage = .error("Sign Up Failed", message: error.localizedDescription)
        }

        isLoading = false
    }
}
