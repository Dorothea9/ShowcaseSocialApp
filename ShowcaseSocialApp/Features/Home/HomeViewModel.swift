//
//  HomeViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Combine
import Foundation

@MainActor
class PostsViewModel: ObservableObject {
    typealias Services = HasAuthService & HasPostService & HasLikeService & HasUserService
    typealias PostContextPair = (post: Post, context: PostsListContext)

    @Published var listInfos: [PostsListContext: PostsListModel] = [:]
    @Published var toastMessage: ToastMessage?

    internal var currentPages: [PostsListContext: Int] = [:]

    internal let services: Services

    private let likeManager: LikeManagerProtocol
    private var cancellables = Set<AnyCancellable>()

    private var originalPostContextPairs: [String: PostContextPair] = [:]

    init(services: Services) {
        self.services = services
        self.likeManager = LikeManager(likeService: services.likeService)

        setupLikeResultSubscription()
    }

    func isOwnPost(_ post: Post) -> Bool {
        post.user.id == services.authService.loggedInUserId
    }

    private func setupLikeResultSubscription() {
        likeManager.likeResultPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] result in
                self?.handleLikeResult(result)
            }
            .store(in: &cancellables)
    }

    private func handleLikeResult(_ result: LikeResult) {
        switch result {
        case .success(let postId):
            handleLikeSuccess(postId: postId)
        case .failure(let postId, let error):
            handleLikeFailure(postId: postId, error: error)
        }
    }

    private func handleLikeSuccess(postId: String) {
        originalPostContextPairs.removeValue(forKey: postId)
    }

    private func handleLikeFailure(postId: String, error: Error) {
        guard let originalPair = originalPostContextPairs[postId] else { return }

        listInfos[originalPair.context]?.updatePost(originalPair.post)

        toastMessage = .error(
            "Like Failed",
            message: "Unable to update like status. Please try again."
        )

        originalPostContextPairs.removeValue(forKey: postId)
    }

    // MARK: - Like Handling

    func toggleLike(for post: Post, of context: PostsListContext) async {
        guard var listInfo = listInfos[context] else { return }

        guard !isOwnPost(post) else {
            toastMessage = .warning(
                "Unable to Like Own Post",
                message: "Don't be a decaf. Liking your own post is not cool."
            )
            return
        }

        originalPostContextPairs[post.id] = (post, context)

        let optimisticPost = post.withToggledLike()
        listInfo.updatePost(optimisticPost)

        listInfos[context] = listInfo

        await likeManager.toggleLike(postId: post.id, shouldLike: optimisticPost.isLiked)
    }

    func loadData(of context: PostsListContext) async {
        listInfos[context]?.isInitialLoading = true
        listInfos[context]?.errorMessage = nil
        let currentPage = 1
        self.currentPages[context] = currentPage

        do {
            let postsResponse = try await loadPosts(of: context, for: currentPage)
            listInfos[context]?.posts = postsResponse.posts
            listInfos[context]?.canLoadMore = postsResponse.pagination.hasNextPage
            listInfos[context]?.errorMessage = nil
        } catch {
            listInfos[context]?.errorMessage = error.localizedDescription
            listInfos[context]?.posts = []
            listInfos[context]?.canLoadMore = false
        }

        listInfos[context]?.isInitialLoading = false
    }

    func loadMorePosts(of context: PostsListContext) async {
        guard listInfos[context]?.isLoadingMore == false,
              listInfos[context]?.canLoadMore == true,
              let currentPage = currentPages[context]
        else { return }

        listInfos[context]?.isLoadingMore = true
        let nextPage = currentPage + 1

        do {
            let postsResponse = try await loadPosts(of: context, for: nextPage)

            listInfos[context]?.posts.append(contentsOf: postsResponse.posts)
            listInfos[context]?.canLoadMore = postsResponse.pagination.hasNextPage
            currentPages[context] = nextPage
        } catch { // TODO: handle
            print("Error loading more posts: \(error.localizedDescription)")
        }

        listInfos[context]?.isLoadingMore = false
    }

    func refreshData(of context: PostsListContext) async {
        // TODO: clear originalPostContextPairs when refreshing
        await loadData(of: context)
    }

    func loadPosts(of context: PostsListContext, for page: Int) async throws -> PostsResponse {
        fatalError("Impossible error")
    }
}

@MainActor
final class HomeViewModel: PostsViewModel {
    typealias Services = HasAuthService & HasPostService & HasLikeService & HasUserService

    var userImageURL: URL? {
        services.authService.loggedInUser?.profilePhotoUrl
    }

    var listInfo: PostsListModel? {
        get {
            listInfos[.homeFeed]
        }
        set {
            listInfos[.homeFeed] = newValue
        }
    }

    private var currentPage: Int? {
        get {
            currentPages[.homeFeed]
        }
        set {
            currentPages[.homeFeed] = newValue
        }
    }

    override init(services: Services) {
        super.init(services: services)

        listInfos = [
            .homeFeed: PostsListModel(context: .homeFeed)
        ]

        currentPages = [.homeFeed: 1]
    }

    func loadData() async {
        await loadData(of: .homeFeed)
    }

    func loadMorePosts() async {
        await loadMorePosts(of: .homeFeed)
    }

    override func loadPosts(of context: PostsListContext, for page: Int) async throws -> PostsResponse {
        guard case .homeFeed = context else {
            fatalError("Impossible error")
        }

        return try await services.postService.getPosts(for: page)
    }

    func toggleLike(for post: Post) async {
        await toggleLike(for: post, of: .homeFeed)
    }
}
