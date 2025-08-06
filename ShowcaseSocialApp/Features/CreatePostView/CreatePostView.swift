//
//  CreatePostView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import SwiftUI

struct CreatePostView: View {
    @EnvironmentObject var coordinator: Coordinator

    @StateObject var viewModel: CreatePostViewModel

    @FocusState private var isTextFieldFocused: Bool

    private var onPostCreated: () async -> Void

    init(services: HasAllServices, onPostCreated: @escaping () async -> Void) {
        self._viewModel = StateObject(wrappedValue: CreatePostViewModel(services: services))
        self.onPostCreated = onPostCreated
    }

    var body: some View {
        VStack(spacing: 8) {
            dragIndicator
                .padding(.vertical, 8)

            headerSection

            textInputSection

            characterCounter
        }
        .padding(.bottom, 32)
        .padding(.horizontal, 16)
        .background(Color.primaryBackground)
        .ignoresSafeArea()
        .onAppear {
            isTextFieldFocused = true
        }
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
    }
}

private extension CreatePostView {
    var dragIndicator: some View {
        RoundedRectangle(cornerRadius: 3)
            .fill(CoffeeTheme.secondaryText)
            .frame(width: 36, height: 5)
    }

    var headerSection: some View {
        HStack(spacing: 16) {
            Button {
                coordinator.dismissSheet()
            } label: {
                Image(systemName: "xmark")
            }
            .circularButton()
            .disabled(viewModel.isLoading)

            Text("Brew a Post")
                .font(.modalTitle)
                .foregroundColor(Color.primaryText)
                .frame(maxWidth: .infinity)

            Button {
                Task {
                    let success = await viewModel.createPost()
                    if success {
                        coordinator.dismissSheet()
                        await onPostCreated()
                    }
                }
            } label: {
                Image(systemName: "paperplane.fill")
            }
            .circularButton(
                isActive: viewModel.isPostValid && !viewModel.isLoading,
                isLoading: viewModel.isLoading
            )
            .disabled(!viewModel.isPostValid || viewModel.isLoading)
        }
    }

    var textInputSection: some View {
        TextEditor(text: $viewModel.postText)
            .focused($isTextFieldFocused)
            .foregroundStyle(Color.textFieldText) // TODO: could put these two (with tint) as extention
            .tint(.textFieldTint)
            .font(.placeholder) // TODO: later change font here and in the placeholder itself, so they match
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: Constants.Design.cornerRadius)
                    .fill(Color.textFieldBackground)
                    .coffeeShadow()
            )
            .overlay(alignment: .topLeading) {
                if viewModel.postText.isEmpty {
                    Text("What's brewing in your mind?")
                        .foregroundColor(.textFieldPlaceholder)
                        .font(.fieldLabel)
                        .padding(24)
                        .allowsHitTesting(false)
                }
            }
            .disabled(viewModel.isLoading)
    }

    var characterCounter: some View {
        Text("\(viewModel.postText.count)/\(Constants.postCharacterLimit)")
            .font(.helperText)
            .foregroundColor(viewModel.isPostUnderCharacterLimit ? .secondaryText : CoffeeTheme.errorText)
            .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

#Preview {
    let services = DependencyContainer()
    let coordinator = Coordinator()
    CreatePostView(services: services, onPostCreated: {})
        .environmentObject(coordinator)
}
