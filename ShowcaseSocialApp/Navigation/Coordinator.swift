//
//  Coordinator.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import SwiftUI

final class Coordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var presentedSheet: Sheet?

    // MARK: - Screens Navigation Handling

    func goToSignInScreen() {
        path.appendScreen(.signIn)
    }

    func goToSignUpScreen() {
        path.appendScreen(.signUp)
    }

    func goToHomeScreen() {
        path = NavigationPath([Screen.home])
    }

    func goToUserProfileScreen(for user: User) {
        path.appendScreen(.profile(user))
    }

    func goToLoggedInUserProfileView() {
        path.appendScreen(.loggedInUserProfile)
    }

    func goToUploadProfilePhotoScreen(profilePhotoUrl: URL?) {
        path.appendScreen(.uploadProfilePhoto(profilePhotoUrl))
    }

    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }

    func popToRootWithoutAnimation() {
        var transaction = Transaction()
        transaction.disablesAnimations = true

        withTransaction(transaction) {
            path = NavigationPath()
        }
    }

    // MARK: - Sheets Handling

    func presentCreatePost(onPostCreated: @escaping () async -> Void) {
        presentedSheet = .createPost(onPostCreated: onPostCreated)
    }

    func dismissSheet() {
        presentedSheet = nil
    }
}

extension NavigationPath {
    mutating func appendScreen(_ screen: Screen) {
        append(screen)
    }
}

enum Screen: Hashable {
    case signIn,
         signUp,
         home,
         profile(User),
         loggedInUserProfile,
         uploadProfilePhoto(URL?)

    static func == (lhs: Screen, rhs: Screen) -> Bool {
        switch (lhs, rhs) {
        case (.signIn, .signIn),
            (.signUp, .signUp),
            (.home, .home),
            (.loggedInUserProfile, .loggedInUserProfile),
            (.uploadProfilePhoto, .uploadProfilePhoto):
            true
        case let (.profile(lhsUser), .profile(rhsUser)):
            lhsUser.id == rhsUser.id
        default:
            false
        }
    }
}

enum Sheet: Identifiable {
    case createPost(onPostCreated: () async -> Void)

    var id: Int {
        switch self {
        case .createPost: 0
        }
    }
}
