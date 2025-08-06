//
//  ToastManager.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import Foundation

@MainActor
class ToastManager: ObservableObject {
    @Published var toasts: [ToastMessage] = []

    private var dismissTasks: [UUID: Task<Void, Never>] = [:]

    static let shared = ToastManager()

    private init() {}

    func showToast(_ message: ToastMessage) {
        toasts.append(message)

        let task = Task { [id = message.id, duration = message.duration] in
            try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            await self.dismissToast(with: id)
        }

        dismissTasks[message.id] = task
    }

    func dismissToast(with id: UUID) async {
        dismissTasks[id]?.cancel()
        dismissTasks.removeValue(forKey: id)

        try? await Task.sleep(nanoseconds: 100_000_000)

        toasts.removeAll { $0.id == id }
    }

    func dismissAllToasts() {
        dismissTasks.values.forEach { $0.cancel() }
        dismissTasks.removeAll()

        toasts.removeAll()
    }

    func showSuccess(_ title: String, message: String? = nil, duration: TimeInterval = 3.0) {
        showToast(ToastMessage(type: .success, title: title, message: message, duration: duration))
    }

    func showInfo(_ title: String, message: String? = nil, duration: TimeInterval = 3.0) {
        showToast(ToastMessage(type: .info, title: title, message: message, duration: duration))
    }

    func showWarning(_ title: String, message: String? = nil, duration: TimeInterval = 3.0) {
        showToast(ToastMessage(type: .warning, title: title, message: message, duration: duration))
    }

    func showError(_ title: String, message: String? = nil, duration: TimeInterval = 3.0) {
        showToast(ToastMessage(type: .error, title: title, message: message, duration: duration))
    }

    // Specific use cases
    func showLogoutSuccess() {
        showSuccess("Logged Out", message: "You have been successfully logged out.")
    }

    func showTokenExpired() {
        showWarning("Session Expired", message: "Your session has expired. Please log in again.")
    }

}
