//
//  UploadProfilePhotoViewModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import Foundation

@MainActor
final class UploadProfilePhotoViewModel: ObservableObject {
    typealias Services = HasProfilePhotoService

    @Published var profilePhotoUrl: URL?
    @Published var isLoading = false
    @Published var toastMessage: ToastMessage?

    private let services: Services

    init(profilePhotoUrl: URL?, services: Services) {
        self.profilePhotoUrl = profilePhotoUrl
        self.services = services
    }

    func uploadProfilePhoto(with imageData: Data) async {
        defer {
            isLoading = false
        }

        isLoading = true
        toastMessage = nil

        do {
            let response = try await services.profilePhotoService.uploadProfilePhoto(imageData)
            profilePhotoUrl = URL(string: Constants.baseURLString + response.profilePhotoUrl)
            toastMessage = .success("Profile Photo Updated", message: "Your profile photo has been updated successfully!")
        } catch NetworkingError.failedToRefreshToken {
            return
        } catch {
            toastMessage = .error("Upload Failed", message: error.localizedDescription)
        }
    }
}
