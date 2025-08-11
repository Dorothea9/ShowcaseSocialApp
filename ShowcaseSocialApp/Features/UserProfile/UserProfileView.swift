//
//  UserProfileView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import SwiftUI

struct UserProfileView: View {
    @EnvironmentObject var coordinator: Coordinator

    @StateObject var viewModel: UserProfileViewModel

    @State var selectedListContext: PostsListContext = .userPosts

    @Namespace var animation

    init(usage: UserProfileUsage, services: HasAllServices) {
        self._viewModel = StateObject(wrappedValue: UserProfileViewModel(usage: usage, services: services))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                headerView

                postsFilter

                postsSection
            }
        }
        .background(Color.primaryBackground)
        .coffeeNavigationBar(title: viewModel.user.fullName) // TODO: Handle writing User's posts vs Posts liked by user... vs My posts vs Posts liked by me
        .backButton()
        .task {
            await viewModel.loadAllData()
        }
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
    }
}

private extension UserProfileView {
    var headerView: some View {
        VStack(spacing: 16) {
            UserImageView(imageURL: viewModel.user.profilePhotoUrl, imageLocation: .profile)
                .overlay {
                    let offset = UserImageLocation.profile.imageSize * 0.35

                    Button {
                        coordinator.goToUploadProfilePhotoScreen(
                            profilePhotoUrl: viewModel.user.profilePhotoUrl,
                            onProfilePhotoChanged: {
                                viewModel.handleProfilePhotoChanged()
                            }
                        )
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .circularButton(style: .circularLight(size: .normal, isOnLightBackground: false))
                    .offset(x: offset, y: offset)
                    .opacity(viewModel.isLoggedInUsersProfile ? 1 : 0)
                }

            Text(viewModel.user.fullName)
                .font(.pageTitle)
                .foregroundColor(.primaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: Constants.Design.cornerRadius)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.activeBackground,
                            CoffeeTheme.cream
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: Constants.Design.cornerRadius)
                .coffeeStroke(lineWidth: 3) // TODO: should change this to be in extension, i don't like that its background plus overlay
        )
        .padding(16)
    }

    var postsFilter: some View {
        HStack {
            ForEach([PostsListContext.userPosts, PostsListContext.userLikedPosts], id: \.self) { listContext in
                VStack(spacing: 8) {
                    Text(listContext.title)
                        .font(.cardTitle)
                        .foregroundColor(isContextSelected(listContext) ? .primaryText : .mutedText)
                        .transition(.opacity)

                    if isContextSelected(listContext) {
                        Capsule()
                            .fill(CoffeeTheme.mediumRoast)
                            .frame(height: 3)
                            .matchedGeometryEffect(id: "listSelectionContext", in: animation)
                    } else {
                        Capsule()
                            .fill(Color.clear)
                            .frame(height: 3)
                    }
                }
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedListContext = listContext
                    }
                }
            }
        }
        .padding(16)
    }

    private func isContextSelected(_ context: PostsListContext) -> Bool {
        context == selectedListContext
    }

    var postsSection: some View {
        Group {
            if let listInfo = viewModel.listInfos[selectedListContext] {
                InfiniteScrollPostsView(
                    postsListViewModel: listInfo,
                    onLoadMore: {
                        Task {
                            await viewModel.loadMorePosts(of: selectedListContext)
                        }
                    },
                    onUserTapped: { post in
                        guard !viewModel.isOwnPost(post) else { return }
                        coordinator.goToUserProfileScreen(for: post.user)
                    },
                    onLikeTapped: { post in
                        Task {
                            await viewModel.toggleLike(for: post, of: selectedListContext)
                        }
                    },
                    onRetry: {
                        Task {
                            await viewModel.loadData(of: selectedListContext)
                        }
                    },
                    onCreatePost: nil
                )
            }
        }
    }
}
