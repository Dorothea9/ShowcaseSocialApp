//
//  RefreshTokenService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import Foundation

protocol RefreshTokenServiceable: Sendable {
    func refreshAccessToken() async throws
    func handleRefreshFailure() async
}

final class RefreshTokenService: RefreshTokenServiceable {
    private let urlSession: URLSession
    private let authInfoStorageService: AuthInfoStorageServiceable
    private let authNotificationService: AuthNotificationServiceable

    init(
        urlSession: URLSession = .shared,
        authInfoStorageService: AuthInfoStorageServiceable,
        authNotificationService: AuthNotificationServiceable
    ) {
        self.urlSession = urlSession
        self.authInfoStorageService = authInfoStorageService
        self.authNotificationService = authNotificationService
    }

    func refreshAccessToken() async throws {
        guard let refreshToken = authInfoStorageService.refreshToken else {
            throw NetworkingError.failedToRefreshToken
        }

        let body = RefreshTokenRequest(refreshToken: refreshToken)
        let request = Request()
            .withPath("/auth/refresh")
            .withMethod(.post)
            .withBody(body)

        let urlRequest = try request.buildURLRequest()
        let (data, response) = try await urlSession.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkingError.failedToRefreshToken
        }

        let refreshTokenResponse = try JSONDecoder().decode(RefreshTokenResponse.self, from: data)
        try authInfoStorageService.updateAccessToken(refreshTokenResponse.accessToken)
    }

    func handleRefreshFailure() async {
        try? authInfoStorageService.clearAuthInfo()
        await authNotificationService.postAuthStateChange(.refreshTokenExpired)
    }
}
