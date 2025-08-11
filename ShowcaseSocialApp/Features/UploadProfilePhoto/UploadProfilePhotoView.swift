//
//  UploadProfilePhotoView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import SwiftUI
import PhotosUI

struct UploadProfilePhotoView: View {
    @EnvironmentObject var coordinator: Coordinator

    @StateObject var viewModel: UploadProfilePhotoViewModel

    @State private var selectedImage: PhotosPickerItem?
    @State private var selectedImageData: Data?

    init(profilePhotoUrl: URL?, onProfilePhotoChanged: @escaping () -> Void, services: HasAllServices) {
        self._viewModel = StateObject(
            wrappedValue: UploadProfilePhotoViewModel(
                profilePhotoUrl: profilePhotoUrl,
                onProfilePhotoChanged: onProfilePhotoChanged,
                services: services
            )
        )
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                headerSection

                UserImageView(
                    imageData: selectedImageData,
                    imageURL: viewModel.profilePhotoUrl,
                    imageLocation: .uploadPhoto
                )

                buttonsSection
            }
            .padding(.horizontal, 16)
        }
        .background(Color.primaryBackground)
        .coffeeNavigationBar(title: "Upload Profile Photo") // TODO: handle this later, so it has appropriate title - Change/Upload
        .backButton()
        .onChange(of: selectedImage) { newValue in
            Task {
                if let data = try? await newValue?.loadTransferable(type: Data.self) {
                    selectedImageData = data
                }
            }
        }
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
    }
}

private extension UploadProfilePhotoView {
    var headerSection: some View {
        Text("Select a photo that represents you best")
            .font(.pageSubtitle)
            .foregroundColor(.mutedText)
            .multilineTextAlignment(.center)
    }

    var buttonsSection: some View {
        VStack(spacing: 8) {
            PhotosPicker(
                selection: $selectedImage,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Button {} label: {
                    Text("Select from Photos")
                }
            }
            .coffeeButton(style: selectedImage == nil ? .primary : .secondary)
            .disabled(viewModel.isLoading) // TODO: handle this

            if selectedImageData != nil {
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedImage = nil
                        selectedImageData = nil
                    }
                } label: {
                    Text("Remove Photo")
                }
                .disabled(viewModel.isLoading)
                .coffeeButton(style: .destructive)
            }

            Button {
                Task {
                    if let selectedImageData {
                        await viewModel.uploadProfilePhoto(with: selectedImageData)
                    }
                }
            } label: {
                Text("Upload Photo")
            }
            .primaryButton(
                isEnabled: selectedImageData != nil && !viewModel.isLoading,
                isLoading: viewModel.isLoading
            )
        }
    }
}
