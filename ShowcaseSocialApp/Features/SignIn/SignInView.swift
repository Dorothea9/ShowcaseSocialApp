//
//  SignInView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import SwiftUI

struct SignInView: View {
    @EnvironmentObject var coordinator: Coordinator

    @StateObject var viewModel: SignInViewModel

    init(services: HasAllServices) {
        self._viewModel = StateObject(wrappedValue: SignInViewModel(services: services))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 8) {
                    Text("Epresso yourself!")
                        .font(.pageTitle)
                        .foregroundColor(.primaryText)
                        .multilineTextAlignment(.center)

                    Text("Connect with your tribe, one sip at a time")
                        .font(.postContent)
                        .foregroundColor(.mutedText)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)

                VStack(spacing: 16) {
                    CoffeeTextField(type: .email, text: $viewModel.email)
                        .disabled(viewModel.isLoading)
                    CoffeeTextField(type: .password, text: $viewModel.password)
                        .disabled(viewModel.isLoading)
                }

                VStack(spacing: 16) {
                    Button {
                        Task {
                            await viewModel.signIn()
                        }
                    } label: {
                        Text("Pour Me In")
                    }
                    .primaryButton(
                        isEnabled: viewModel.isFormValid && !viewModel.isLoading,
                        isLoading: viewModel.isLoading
                    )

                    VStack(spacing: 12) {
                        Button {
                            coordinator.goToSignUpScreen()
                        } label: {
                            Text("Need to create an account? Join the roast")
                        }
                        .ternaryButton()
                        .disabled(viewModel.isLoading)
                    }
                    .padding(.top, 8)
                }
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color.primaryBackground)
        .coffeeNavigationBar(title: "")
        .onReceive(viewModel.$toastMessage) { toastMessage in
            guard let toastMessage else { return }
            ToastManager.shared.showToast(toastMessage)
        }
        .withToastContainer()
    }
}
