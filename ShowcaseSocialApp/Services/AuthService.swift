//
//  AuthService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import Foundation

protocol HasAuthService: Sendable {
    var authService: AuthServiceable { get }
}

protocol AuthServiceable: Sendable {
    var isAuthenticated: Bool { get }
    var loggedInUser: User? { get }
    var loggedInUserId: String? { get }

    func register(email: String, firstName: String, lastName: String, password: String) async throws
    func login(email: String, password: String) async throws
    func logout() async
}

final class AuthService: AuthServiceable {
    private let networkingRepository: NetworkingRepositoryProtocol
    private let authInfoStorageService: AuthInfoStorageServiceable
    private let authNotificationService: AuthNotificationServiceable

    init(
        networkingRepository: NetworkingRepositoryProtocol,
        authInfoStorageService: AuthInfoStorageServiceable,
        authNotificationService: AuthNotificationServiceable
    ) {
        self.networkingRepository = networkingRepository
        self.authInfoStorageService = authInfoStorageService
        self.authNotificationService = authNotificationService
    }

    var isAuthenticated: Bool {
        authInfoStorageService.accessToken != nil
    }

    var loggedInUser: User? {
        authInfoStorageService.currentUser
    }

    var loggedInUserId: String? {
        loggedInUser?.id
    }

    func register(email: String, firstName: String, lastName: String, password: String) async throws {
        let body = RegisterRequestModel(email: email, firstName: firstName, lastName: lastName, password: password)

        let request = Request()
            .withPath("/auth/register")
            .withMethod(.post)
            .withBody(body)

        let response: AuthResponse = try await networkingRepository.execute(request)
        try authInfoStorageService.storeAuthInfo(from: response)
        await authNotificationService.postAuthStateChange(.loggedIn)
    }

    func login(email: String, password: String) async throws {
        let body = LoginRequestModel(email: email, password: password)

        let request = Request()
            .withPath("/auth/login")
            .withMethod(.post)
            .withBody(body)

        let response: AuthResponse = try await networkingRepository.execute(request)
        try authInfoStorageService.storeAuthInfo(from: response)
        await authNotificationService.postAuthStateChange(.loggedIn)
    }

    func logout() async {
        let refreshToken = authInfoStorageService.refreshToken

        try? authInfoStorageService.clearAuthInfo()
        await authNotificationService.postAuthStateChange(.loggedOut)

        guard let refreshToken else { return }
        Task.detached { [networkingRepository] in
            let body = LogoutRequest(refreshToken: refreshToken)
            let request = Request()
                .withPath("/auth/logout")
                .withMethod(.post)
                .withBody(body)

            try? await networkingRepository.executeWithoutResponse(request)
        }
    }
}
