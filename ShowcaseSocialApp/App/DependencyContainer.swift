//
//  DependencyContainer.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 29/07/2025.
//

import Foundation
import SwiftUICore

protocol HasAllServices: HasAuthInfoStorageService,
                         HasAuthService,
                         HasUserService,
                         HasPostService,
                         HasLikeService,
                         HasProfilePhotoService,
                         HasAuthNotificationService {}

final class DependencyContainer: Sendable, HasAllServices, ObservableObject {
    let authInfoStorageService: AuthInfoStorageServiceable
    let authService: AuthServiceable
    let userService: UserServiceable
    let postService: PostServiceable
    let likeService: LikeServiceable
    let profilePhotoService: ProfilePhotoServiceable
    let authNotificationService: AuthNotificationServiceable

    init() {
        authInfoStorageService = AuthInfoStorageService()
        let authNotificationService = AuthNotificationService()

        let refreshTokenService = RefreshTokenService(
            authInfoStorageService: authInfoStorageService,
            authNotificationService: authNotificationService
        )

        let networkingRepository = NetworkingRepository(
            authInfoStorageService: authInfoStorageService,
            refreshTokenService: refreshTokenService
        )

        self.authService = AuthService(
            networkingRepository: networkingRepository,
            authInfoStorageService: authInfoStorageService,
            authNotificationService: authNotificationService
        )

        self.userService = UserService(networkingRepository: networkingRepository)
        self.postService = PostService(networkingRepository: networkingRepository)
        self.likeService = LikeService(networkingRepository: networkingRepository)
        self.profilePhotoService = ProfilePhotoService(networkingRepository: networkingRepository)

        self.authNotificationService = authNotificationService
    }
}
