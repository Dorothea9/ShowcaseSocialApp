//
//  UserProfileViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import Foundation
import Combine

enum UserProfileUsage {
    case loggedInUser
    case user(User)
}

@MainActor
final class UserProfileViewModel: PostsViewModel {
    @Published var user: User

    let isLoggedInUsersProfile: Bool

    init(usage: UserProfileUsage, services: Services) {
        switch usage {
        case let .user(user):
            self.user = user
            self.isLoggedInUsersProfile = user == services.authService.loggedInUser
        case .loggedInUser:
            guard let loggedInUser = services.authService.loggedInUser else {
                fatalError("Impossible error")
            }
            self.user = loggedInUser
            self.isLoggedInUsersProfile = true
        }

        super.init(services: services)

        self.listInfos = [
            .userPosts: PostsListModel(context: .userPosts),
            .userLikedPosts: PostsListModel(context: .userLikedPosts)
        ]

        self.currentPages = [.userPosts: 1, .userLikedPosts: 1]
    }

    // MARK: - Existing Methods (unchanged)

    func loadAllData() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask {
                await self.loadData(of: .userPosts)
            }
            group.addTask {
                await self.loadData(of: .userLikedPosts)
            }
        }
    }

    override func loadPosts(of context: PostsListContext, for page: Int) async throws -> PostsResponse {
        switch context {
        case .homeFeed:
            fatalError("Impossible branch")
        case .userPosts:
            try await services.userService.getPostsByUser(with: user.id, for: page)
        case .userLikedPosts:
            try await services.userService.getLikedPostsByUser(with: user.id, for: page)
        }
    }

    func handleProfilePhotoChanged() {
        guard isLoggedInUsersProfile, let user = services.authService.loggedInUser else { return }
        self.user = user
    }
}
