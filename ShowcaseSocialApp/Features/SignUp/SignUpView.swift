//
//  SignUpView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var router: Coordinator

    @StateObject var viewModel: SignUpViewModel

    init(services: HasAllServices) {
        self._viewModel = StateObject(wrappedValue: SignUpViewModel(services: services))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("Join the roast!")
                        .font(.pageTitle)
                        .foregroundColor(.primaryText)

                    Text("Create your account and start sharing your coffee journey")
                        .font(.postContent)
                        .foregroundColor(.mutedText)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)

                VStack(spacing: 20) {
                    CoffeeTextField(type: .email, text: $viewModel.email)
                        .disabled(viewModel.isLoading)
                    CoffeeTextField(type: .firstName, text: $viewModel.firstName)
                        .disabled(viewModel.isLoading)
                    CoffeeTextField(type: .lastName, text: $viewModel.lastName)
                        .disabled(viewModel.isLoading)
                    CoffeeTextField(type: .password, text: $viewModel.password)
                        .disabled(viewModel.isLoading)
                }

                VStack(spacing: 16) {
                    Button {
                        Task {
                            await viewModel.signUp()
                        }
                    } label: {
                        Text("Let's Get Brewing")
                    }
                    .primaryButton(
                        isEnabled: viewModel.isFormValid && !viewModel.isLoading,
                        isLoading: viewModel.isLoading
                    )

                    Button {
                        router.goBack()
                    } label: {
                        Text("Already have an account? Pour In")
                    }
                    .ternaryButton()
                    .disabled(viewModel.isLoading)
                    .padding(.top, 8)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color.primaryBackground)
        .coffeeNavigationBar(title: "")
        .backButton()
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
    }
}
