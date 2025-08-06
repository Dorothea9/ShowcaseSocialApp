//
//  ToastContainer.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import SwiftUI

struct ToastContainer<Content: View>: View {
    @StateObject private var toastManager = ToastManager.shared

    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            content

            VStack {
                Spacer()

                VStack(spacing: 8) {
                    ForEach(Array(toastManager.toasts.enumerated()), id: \.element.id) { index, toast in
                        ToastView(message: toast) {
                            await toastManager.dismissToast(with: toast.id)
                        }
                        .padding(.horizontal, 16)
                        .transition(.asymmetric(
                            insertion: .move(edge: .bottom).combined(with: .opacity),
                            removal: .opacity
                        ))
                        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: toastManager.toasts.count)
                        .onTapGesture {
                            Task {
                                await toastManager.dismissToast(with: toast.id)
                            }
                        }
                        .zIndex(Double(index))
                    }
                }
                .padding(.bottom, 50)
            }
            .ignoresSafeArea()
        }
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: toastManager.toasts.count)
    }
}

extension View {
    func withToastContainer() -> some View {
        ToastContainer {
            self
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        Text("Multi-Toast Examples")
            .font(.pageTitle)
            .foregroundColor(.primaryText)

        Button("Show Error Toast") {
            ToastManager.shared.showError("Error", message: "Something went wrong!")
        }
        .padding()
        .background(CoffeeTheme.errorBackground)
        .foregroundColor(.primaryText)
        .cornerRadius(8)

        Button("Show Info Toast") {
            ToastManager.shared.showInfo("Info", message: "This is an informational message.")
        }
        .padding()
        .background(CoffeeTheme.infoBackground)
        .foregroundColor(.primaryText)
        .cornerRadius(8)

        Button("Show Multiple Toasts") {
            ToastManager.shared.showSuccess("First Toast", message: "This is the first toast")
            ToastManager.shared.showInfo("Second Toast", message: "This is the second toast")
            ToastManager.shared.showWarning("Third Toast", message: "This is the third toast")
            ToastManager.shared.showError("Fourth Toast", message: "This is the fourth toast")
        }
        .padding()
        .background(CoffeeTheme.cream)
        .foregroundColor(.primaryText)
        .cornerRadius(8)

        Button("Clear All Toasts") {
            ToastManager.shared.dismissAllToasts()
        }
        .padding()
        .background(CoffeeTheme.errorBackground)
        .foregroundColor(.primaryText)
        .cornerRadius(8)
    }
    .padding()
    .background(Color.primaryBackground)
    .withToastContainer()
}
