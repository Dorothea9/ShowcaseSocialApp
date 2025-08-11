//
//  NetworkingRepository.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

protocol NetworkingRepositoryProtocol: Sendable {
    func execute<T: Decodable & Sendable>(_ request: Request) async throws -> T
    func executeWithoutResponse(_ request: Request) async throws
}

final class NetworkingRepository: NetworkingRepositoryProtocol {
    private let urlSession: URLSession
    private let authInfoStorageService: AuthInfoStorageServiceable
    private let refreshTokenService: RefreshTokenServiceable

    init(
        urlSession: URLSession = .shared,
        authInfoStorageService: AuthInfoStorageServiceable,
        refreshTokenService: RefreshTokenServiceable
    ) {
        self.urlSession = urlSession
        self.authInfoStorageService = authInfoStorageService
        self.refreshTokenService = refreshTokenService
    }

    func execute<T: Decodable & Sendable>(_ request: Request) async throws -> T {
        let data = try await performRequest(request, retrying: true)

        guard let result = try? JSONDecoder().decode(T.self, from: data) else {
            throw NetworkingError.decodingError
        }

        return result
    }

    func executeWithoutResponse(_ request: Request) async throws {
        _ = try await performRequest(request, retrying: true)
    }
}

private extension NetworkingRepository {
    func performRequest(_ request: Request, retrying: Bool) async throws -> Data {
        // Get access token if auth is required
        let accessToken = request.requiresAuth ? authInfoStorageService.accessToken : nil

        let urlRequest = try request.buildURLRequest(with: accessToken)
        let (data, response) = try await urlSession.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkingError.badServerResponse
        }

        // Handle 401 with token refresh if Auth is required
        if httpResponse.statusCode == 401 && request.requiresAuth && retrying {
            do {
                try await refreshTokenService.refreshAccessToken()
                return try await performRequest(request, retrying: false)
            } catch {
                await refreshTokenService.handleRefreshFailure()
                throw NetworkingError.failedToRefreshToken
            }
        }

        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkingError.invalidStatusCode(httpResponse.statusCode)
        }

        return data
    }
}
