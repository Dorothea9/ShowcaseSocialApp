//
//  InfiniteScrollPostsView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import SwiftUI

struct InfiniteScrollPostsView: View {
    let viewModel: PostsListModel
    let onLoadMore: () -> Void
    let onUserTapped: ((Post) -> Void)?
    let onLikeTapped: (Post) -> Void
    let onRetry: () -> Void
    let onCreatePost: (() -> Void)?
    let onScrollStateChanged: ((Bool) -> Void)?

    init(
        postsListViewModel: PostsListModel,
        onLoadMore: @escaping () -> Void,
        onUserTapped: ((Post) -> Void)? = nil,
        onLikeTapped: @escaping (Post) -> Void,
        onRetry: @escaping () -> Void,
        onCreatePost: (() -> Void)? = nil,
        onScrollStateChanged: ((Bool) -> Void)? = nil
    ) {
        self.viewModel = postsListViewModel
        self.onLoadMore = onLoadMore
        self.onUserTapped = onUserTapped
        self.onLikeTapped = onLikeTapped
        self.onRetry = onRetry
        self.onCreatePost = onCreatePost
        self.onScrollStateChanged = onScrollStateChanged
    }

    var body: some View { // TODO: consider making it a ZStack with changing visibility of elements
        if viewModel.isInitialLoading {
            LoadingPostsView(context: viewModel.context)
        } else if let errorMessage = viewModel.errorMessage {
            ErrorPostsView(message: errorMessage, onRetry: onRetry)
        } else if viewModel.posts.isEmpty {
            NoPostsView(context: viewModel.context, onCreatePost: onCreatePost)
        } else {
            postsListView
        }
    }
}

private extension InfiniteScrollPostsView {
    var postsListView: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.posts) { post in
                    PostView(
                        post: post,
                        onUserTapped: {
                            onUserTapped?(post)
                        },
                        onLikeTapped: {
                            onLikeTapped(post)
                        }
                    )
                }

                if shouldShowLoadMoreIndicator {
                    LoadMorePostsView()
                        .id(viewModel.posts.count)
                        .onAppear {
                            if !viewModel.isLoadingMore && canLoadMore {
                                onLoadMore()
                            }
                        }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
    }

    var shouldShowLoadMoreIndicator: Bool {
        viewModel.isLoadingMore || canLoadMore
    }

    var canLoadMore: Bool {
        viewModel.canLoadMore
    }
}
