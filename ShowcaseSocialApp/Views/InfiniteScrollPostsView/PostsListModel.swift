//
//  PostsListViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import Foundation

struct PostsListModel {
    let context: PostsListContext
    var posts: [Post] = []
    var canLoadMore: Bool = false
    var isLoadingMore: Bool = false
    var isInitialLoading: Bool = true
    var errorMessage: String?

    mutating func updatePost(_ updatedPost: Post) {
        if let index = posts.firstIndex(where: { $0.id == updatedPost.id }) {
            posts[index] = updatedPost
        }
    }

    func getPost(by id: String) -> Post? {
        posts.first(where: { $0.id == id })
    }
}
