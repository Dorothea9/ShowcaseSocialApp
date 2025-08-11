//
//  CoordinatorView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import SwiftUI

struct CoordinatorView: View {
    @EnvironmentObject private var dependencies: DependencyContainer
    @StateObject private var coordinator = Coordinator()
    @State private var isAuthenticated = false

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            Group {
                if isAuthenticated {
                    HomeView(services: dependencies)
                        .transition(.move(edge: .bottom))
                } else {
                    SignInView(services: dependencies)
                        .transition(.move(edge: .bottom))
                }
            }
            .navigationDestination(for: Screen.self) { screen in
                switch screen {
                case .signIn, .home:
                    fatalError("Impossible error - These screens should not be called using Coordinator")
                case .signUp:
                    SignUpView(services: dependencies)
                case let .profile(user):
                    UserProfileView(usage: .user(user), services: dependencies)
                case .loggedInUserProfile:
                    UserProfileView(usage: .loggedInUser, services: dependencies)
                case let .uploadProfilePhoto(profilePhotoUrl, onProfilePhotoChanged):
                    UploadProfilePhotoView(profilePhotoUrl: profilePhotoUrl, onProfilePhotoChanged: onProfilePhotoChanged, services: dependencies)
                }
            }
        }
        .sheet(item: $coordinator.presentedSheet) { sheetDestination in
            switch sheetDestination {
            case let .createPost(onPostCreated):
                CreatePostView(services: dependencies, onPostCreated: onPostCreated)
                    .presentationDetents([.height(280), .medium])
                    .presentationDragIndicator(.hidden)
                    .presentationCornerRadius(Constants.Design.cornerRadius)
            }
        }
        .environmentObject(coordinator)
        .withToastContainer()
        .background(Color.primaryBackground)
        .tint(.primaryText)
        .onAppear {
            isAuthenticated = dependencies.authService.isAuthenticated
        }
        .environment(\.logoutAction, LogoutAction {
            await dependencies.authService.logout()
        })
        .onReceive(NotificationCenter.default.publisher(for: .authStateChanged)) { notification in
            guard let authState = notification.userInfo?[AuthStateNotification.stateKey] as? AuthState else {
                return
            }

            coordinator.popToRootWithoutAnimation()
            coordinator.dismissSheet()
            ToastManager.shared.dismissAllToasts()

            withAnimation(.easeInOut(duration: 0.3)) {
                handleAuthStateChange(authState)
            }
        }
    }

    private func handleAuthStateChange(_ authState: AuthState) {
        switch authState {
        case .loggedIn:
            isAuthenticated = true
        case .loggedOut:
            isAuthenticated = false
        case .refreshTokenExpired:
            ToastManager.shared.showTokenExpired()
            isAuthenticated = false
        }
    }
}

struct LogoutAction: Sendable {
    let action: @Sendable () async -> Void
}

struct LogoutActionKey: EnvironmentKey {
    static let defaultValue = LogoutAction(action: {})
}

extension EnvironmentValues {
    var logoutAction: LogoutAction {
        get { self[LogoutActionKey.self] }
        set { self[LogoutActionKey.self] = newValue }
    }
}
