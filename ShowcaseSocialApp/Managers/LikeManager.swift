//
//  LikeManager.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 03/08/2025.
//

import Foundation
@preconcurrency import Combine

enum LikeResult {
    case success(postId: String)
    case failure(postId: String, error: Error)
}

protocol LikeManagerProtocol: Sendable {
    var likeResultPublisher: AnyPublisher<LikeResult, Never> { get }
    func toggleLike(postId: String, shouldLike: Bool) async
}

final class LikeManager: LikeManagerProtocol {
    private let likeService: LikeServiceable
    private let debounceDelay: TimeInterval = 0.5

    private let likeResultSubject = PassthroughSubject<LikeResult, Never>()
    nonisolated var likeResultPublisher: AnyPublisher<LikeResult, Never> {
        likeResultSubject.eraseToAnyPublisher()
    }

    @MainActor private var pendingTasks: [String: Task<Void, Never>] = [:]

    init(likeService: LikeServiceable) {
        self.likeService = likeService
    }

    deinit {
        for task in pendingTasks.values {
            task.cancel()
        }
        pendingTasks.removeAll()
    }

    @MainActor
    func toggleLike(postId: String, shouldLike: Bool) async {
        pendingTasks[postId]?.cancel()

        let task = Task { @MainActor in
            do {
                try await Task.sleep(nanoseconds: UInt64(debounceDelay * 1_000_000_000))
            } catch {
                return
            }

            guard !Task.isCancelled else { return }

            await performLikeOperation(postId: postId, shouldLike: shouldLike)

            pendingTasks.removeValue(forKey: postId)
        }

        pendingTasks[postId] = task
    }

    private func performLikeOperation(postId: String, shouldLike: Bool) async {
        do {
            if shouldLike {
                try await likeService.likePost(with: postId)
            } else {
                try await likeService.unlikePost(with: postId)
            }

            likeResultSubject.send(.success(postId: postId))

        } catch NetworkingError.invalidStatusCode(let statusCode) where statusCode == 409 || statusCode == 422 {
            // 409 in like - Conflict, Post already liked
            // 422 in unlike - Unprocessable entity, Post is not liked by user
            // Both are considered success since the desired state is achieved
            likeResultSubject.send(.success(postId: postId))
        } catch NetworkingError.failedToRefreshToken {
            return
        } catch {
            likeResultSubject.send(.failure(postId: postId, error: error))
        }
    }
}
