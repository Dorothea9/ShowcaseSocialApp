//
//  LikeService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 03/08/2025.
//

import Foundation

protocol HasLikeService: Sendable {
    var likeService: LikeServiceable { get }
}

protocol LikeServiceable: Sendable {
    func likePost(with id: String) async throws
    func unlikePost(with id: String) async throws
}

final class LikeService: LikeServiceable {
    private let networkingRepository: NetworkingRepositoryProtocol

    init(networkingRepository: NetworkingRepositoryProtocol) {
        self.networkingRepository = networkingRepository
    }

    func likePost(with id: String) async throws {
        let request = Request()
            .withPath("/posts/\(id)/like")
            .withMethod(.post)
            .withAuthorization()

        try await networkingRepository.executeWithoutResponse(request)
    }

    func unlikePost(with id: String) async throws {
        let request = Request()
            .withPath("/posts/\(id)/like")
            .withMethod(.delete)
            .withAuthorization()

        try await networkingRepository.executeWithoutResponse(request)
    }
}
