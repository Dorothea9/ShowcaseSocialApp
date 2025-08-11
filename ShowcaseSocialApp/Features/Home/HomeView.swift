//
//  HomeView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var coordinator: Coordinator

    @Environment(\.logoutAction) private var logoutAction

    @StateObject var viewModel: HomeViewModel

    init(services: HasAllServices) {
        self._viewModel = StateObject(wrappedValue: HomeViewModel(services: services))
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            InfiniteScrollPostsView(
                postsListViewModel: viewModel.listInfo!,
                onLoadMore: {
                    Task {
                        await viewModel.loadMorePosts()
                    }
                },
                onUserTapped: { post in
                    coordinator.goToUserProfileScreen(for: post.user)
                },
                onLikeTapped: { post in
                    Task {
                        await viewModel.toggleLike(for: post)
                    }
                },
                onRetry: {
                    Task {
                        await viewModel.loadData()
                    }
                },
                onCreatePost: {
                    coordinator.presentCreatePost(onPostCreated: onPostCreated)
                }
            )
            .background(Color.primaryBackground)

            Button {
                coordinator.presentCreatePost(onPostCreated: onPostCreated)
            } label: {
                Image(systemName: "plus")
            }
            .circularButton(style: .circularDark(size: .large))
            .padding(.trailing, 24)
            .padding(.bottom, 16)
        }
        .navigationTitle("Coffee Feed")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden()
        .tint(.primaryText)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    Task { await logoutAction.action() }
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .scaleEffect(x: -1, y: 1)
                        .offset(x: -2)
                }
                .circularButton(style: .circularLight(size: .small, isOnLightBackground: false))
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    coordinator.goToLoggedInUserProfileView()
                } label: {
                    AsyncImage(url: viewModel.userImageURL) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .clipShape(Circle())
                        default:
                            Image(systemName: "person")
                        }
                    }
                }
                .circularButton(style: .circularLight(size: .small, isOnLightBackground: false))
            }
        }
        .toolbarBackground(Color.primaryBackground, for: .navigationBar)
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
        .refreshable {
            await viewModel.loadData()
        }
        .task {
            await viewModel.loadData()
        }
    }
}

private extension HomeView {
    var onPostCreated: () async -> Void {
        return {
            await viewModel.loadData()
        }
    }
}
