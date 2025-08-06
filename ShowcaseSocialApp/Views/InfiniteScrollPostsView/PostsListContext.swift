//
//  PostsListContext.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import Foundation

enum PostsListContext: Hashable, CaseIterable {
    case homeFeed
    case userPosts
    case userLikedPosts

    var title: String {
        switch self {
        case .homeFeed:
            "Home Feed"
        case .userPosts:
            "Posts"
        case .userLikedPosts:
            "Liked Posts"
        }
    }

    var loadingMessage: String { // TODO: can change it after, so it says your posts / Liam's posts
        switch self {
        case .homeFeed:
            return "Brewing fresh posts..."
        case .userPosts:
            return "Loading user posts..."
        case .userLikedPosts:
            return "Loading liked posts..."
        }
    }

    var noPostsTitle: String {
        switch self {
        case .homeFeed:
            return "No coffee posts yet"
        case .userPosts:
            return "No posts yet"
        case .userLikedPosts:
            return "No liked posts yet"
        }
    }

    var noPostsSubtitle: String {
        switch self {
        case .homeFeed:
            return "Be the first to share your coffee experience!"
        case .userPosts:
            return "This user hasn't shared any coffee posts yet"
        case .userLikedPosts:
            return "No liked posts to show"
        }
    }

    var showCreateButton: Bool {
        switch self {
        case .homeFeed:
            return true
        case .userPosts, .userLikedPosts:
            return false
        }
    }
}
