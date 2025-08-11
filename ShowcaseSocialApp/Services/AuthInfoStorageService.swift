//
//  AuthInfoStorageService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import Foundation

protocol StorageService: Sendable {
    associatedtype KeyType: RawRepresentable where KeyType.RawValue == String

    var storageRepository: StorageRepositoryProtocol { get }
}

extension StorageService {
    func get<T: Codable & Sendable>(_ key: KeyType, as type: T.Type) throws -> T? {
        try storageRepository.getItem(for: key.rawValue, as: type)
    }

    func set<T: Codable & Sendable>(_ key: KeyType, value: T?) throws {
        try storageRepository.saveItem(for: key.rawValue, value: value)
    }

    func remove(_ key: KeyType) throws {
        try storageRepository.removeItem(for: key.rawValue)
    }
}

protocol HasAuthInfoStorageService: Sendable {
    var authInfoStorageService: AuthInfoStorageServiceable { get }
}

protocol AuthInfoStorageServiceable: Sendable {
    var accessToken: String? { get }
    var refreshToken: String? { get }
    var currentUser: User? { get }
    var currentUserId: String? { get }

    func storeAuthInfo(from authResponse: AuthResponse) throws
    func clearAuthInfo() throws
    func updateAccessToken(_ accessToken: String) throws
    func updateUserInfo(_ user: User) throws
    func updateProfilePhotoUrlString(_ newUrlString: String?) throws
}

struct AuthInfoStorageService: AuthInfoStorageServiceable {
    let tokenStorage: TokenStorageService
    let userInfoStorage: UserInfoStorageService

    init(
        tokenStorage: TokenStorageService = TokenStorageService(),
        userInfoStorage: UserInfoStorageService = UserInfoStorageService()
    ) {
        self.tokenStorage = tokenStorage
        self.userInfoStorage = userInfoStorage
    }

    // MARK: - Token Management
    var accessToken: String? {
        tokenStorage.accessToken
    }

    var refreshToken: String? {
        tokenStorage.refreshToken
    }

    // MARK: - User Info Management
    var currentUser: User? { // TODO: rename to loggedInUser
        userInfoStorage.currentUser
    }

    var currentUserId: String? {
        currentUser?.id
    }

    // MARK: - Combined Operations
    func storeAuthInfo(from authResponse: AuthResponse) throws {
        try tokenStorage.storeTokens(from: authResponse)
        try userInfoStorage.storeUserInfo(authResponse.user)
    }

    func clearAuthInfo() throws {
        try tokenStorage.clearTokens()
        try userInfoStorage.clearUserInfo()
    }

    func updateAccessToken(_ accessToken: String) throws {
        try tokenStorage.updateAccessToken(accessToken)
    }

    func updateUserInfo(_ user: User) throws {
        try userInfoStorage.storeUserInfo(user)
    }

    func updateProfilePhotoUrlString(_ newUrlString: String?) throws {
        guard var currentUser else {
            fatalError("Impossible error")
        }
        currentUser.profilePhotoURLString = newUrlString
        try userInfoStorage.storeUserInfo(currentUser)
    }
}

// MARK: - Token Storage

struct TokenStorageService: StorageService {
    typealias KeyType = TokenKey

    var storageRepository: StorageRepositoryProtocol

    init(storageRepository: StorageRepositoryProtocol = KeychainRepository(service: "token_storage_service")) {
        self.storageRepository = storageRepository
    }

    var accessToken: String? {
        try? get(.accessToken, as: String.self)
    }

    var refreshToken: String? {
        try? get(.refreshToken, as: String.self)
    }

    func storeTokens(from authResponse: AuthResponse) throws {
        try set(.accessToken, value: authResponse.accessToken)
        try set(.refreshToken, value: authResponse.refreshToken)
    }

    func clearTokens() throws {
        try remove(.accessToken)
        try remove(.refreshToken)
    }

    func updateAccessToken(_ accessToken: String) throws {
        try set(.accessToken, value: accessToken)
    }
}

// MARK: - User Info Storage

struct UserInfoStorageService: StorageService {
    typealias KeyType = UserInfoKey

    var storageRepository: StorageRepositoryProtocol

    init(storageRepository: StorageRepositoryProtocol = UserDefaultsRepository()) {
        self.storageRepository = storageRepository
    }

    var currentUser: User? {
        try? get(.userInfo, as: User.self)
    }

    func storeUserInfo(_ userInfo: User) throws {
        try set(.userInfo, value: userInfo)
    }

    func clearUserInfo() throws {
        try remove(.userInfo)
    }
}

// MARK: - Storage Keys

enum TokenKey: String {
    case accessToken = "access_token"
    case refreshToken = "refresh_token"
}

enum UserInfoKey: String {
    case userInfo = "user_info"
}
