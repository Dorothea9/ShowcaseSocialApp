//
//  ShowcaseSocialApp.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import SwiftUI

@main
struct ShowcaseSocialApp: App {
    @StateObject private var dependencies = DependencyContainer()

    var body: some Scene {
        WindowGroup {
            CoordinatorView()
                .environmentObject(dependencies)
        }
    }
}
