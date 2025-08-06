//
//  CreatePostViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import Foundation

@MainActor
final class CreatePostViewModel: ObservableObject {
    typealias Services = HasPostService

    @Published var postText = ""
    @Published var isLoading = false
    @Published var toastMessage: ToastMessage?

    var isPostValid: Bool {
        !postTextTrimmed.isEmpty && isPostUnderCharacterLimit
    }

    var isPostUnderCharacterLimit: Bool {
        postText.count <= Constants.postCharacterLimit
    }

    private var postTextTrimmed: String {
        postText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private let services: Services

    init(services: Services) {
        self.services = services
    }

    func createPost() async -> Bool {
        isLoading = true

        do {
            try await services.postService.createPost(with: postTextTrimmed)
            toastMessage = .success("Post created successfully!")
            isLoading = false
            return true
        } catch {
            toastMessage = .error("Failed to create post", message: error.localizedDescription)
            isLoading = false
            return false
        }
    }
}
