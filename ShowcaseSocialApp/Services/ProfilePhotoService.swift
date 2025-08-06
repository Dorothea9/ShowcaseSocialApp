//
//  ProfilePhotoService.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import Foundation

protocol HasProfilePhotoService: Sendable {
    var profilePhotoService: ProfilePhotoServiceable { get }
}

protocol ProfilePhotoServiceable: Sendable {
    func uploadProfilePhoto(_ imageData: Data) async throws -> ProfilePhotoResponse
    func deleteProfilePhoto() async throws
}

final class ProfilePhotoService: ProfilePhotoServiceable {
    private let networkingRepository: NetworkingRepositoryProtocol

    init(networkingRepository: NetworkingRepositoryProtocol) {
        self.networkingRepository = networkingRepository
    }

    func uploadProfilePhoto(_ imageData: Data) async throws -> ProfilePhotoResponse {
        let request = Request()
            .withPath("/profile-photo")
            .withMethod(.put)
            .withAuthorization()
            .withMultipartFormData(imageData: imageData, fieldName: "photo", fileName: "profile.jpg")

        let response: ProfilePhotoResponse = try await networkingRepository.execute(request)
        return response
    }

    func deleteProfilePhoto() async throws {
        let request = Request()
            .withPath("/profile-photo")
            .withMethod(.delete)
            .withAuthorization()

        try await networkingRepository.executeWithoutResponse(request)
    }
}
