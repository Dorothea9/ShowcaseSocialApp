//
//  UserService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 29/07/2025.
//

import Foundation

protocol HasUserService: Sendable {
    var userService: UserServiceable { get }
}

protocol UserServiceable: Sendable {
    func getUser(for id: String) async throws -> User?
    func getPostsByUser(with id: String, for page: Int) async throws -> PostsResponse
    func getLikedPostsByUser(with id: String, for page: Int) async throws -> PostsResponse
}

final class UserService: UserServiceable {
    private let networkingRepository: NetworkingRepositoryProtocol

    init(networkingRepository: NetworkingRepositoryProtocol) {
        self.networkingRepository = networkingRepository
    }

    func getUser(for id: String) async throws -> User? {
        let request = Request()
            .withPath("/users/\(id)")

        let user: User = try await networkingRepository.execute(request)
        return user
    }

    func getPostsByUser(with id: String, for page: Int) async throws -> PostsResponse {
        let request = Request()
            .withPath("/users/\(id)/posts")
            .withQueryParameters(["page": String(page)])
            .withAuthorization()

        let postsResponse: PostsResponse = try await networkingRepository.execute(request)
        return postsResponse
    }

    func getLikedPostsByUser(with id: String, for page: Int) async throws -> PostsResponse {
        let request = Request()
            .withPath("/users/\(id)/likes")
            .withQueryParameters(["page": String(page)])
            .withAuthorization()

        let likedPosts: PostsResponse = try await networkingRepository.execute(request)
        return likedPosts
    }
}
