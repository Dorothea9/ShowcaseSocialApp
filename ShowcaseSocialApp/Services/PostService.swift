//
//  PostService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

protocol HasPostService: Sendable {
    var postService: PostServiceable { get }
}

protocol PostServiceable: Sendable {
    func getPosts(for page: Int) async throws -> PostsResponse
    func createPost(with text: String) async throws
    func deletePost(with id: String) async throws
}

final class PostService: PostServiceable {
    private let networkingRepository: NetworkingRepositoryProtocol

    init(networkingRepository: NetworkingRepositoryProtocol) {
        self.networkingRepository = networkingRepository
    }

    func getPosts(for page: Int) async throws -> PostsResponse {
        let request = Request()
            .withPath("/posts")
            .withQueryParameters(["page": String(page)])
            .withAuthorization()

        let postsResponse: PostsResponse = try await networkingRepository.execute(request)
        return postsResponse
    }

    func createPost(with text: String) async throws {
        let body = CreatePostRequestModel(text: text)

        let request = Request()
            .withPath("/posts")
            .withMethod(.post)
            .withBody(body)
            .withAuthorization()

        try await networkingRepository.executeWithoutResponse(request)
    }

    func deletePost(with id: String) async throws {
        let request = Request()
            .withPath("/posts/\(id)")
            .withMethod(.delete)
            .withAuthorization()

        try await networkingRepository.executeWithoutResponse(request)
    }
}
