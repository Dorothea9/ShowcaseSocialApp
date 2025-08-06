//
//  BackButton.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 04/08/2025.
//

import SwiftUI

struct BackButtonModifier: ViewModifier {
    @EnvironmentObject var coordinator: Coordinator

    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        coordinator.goBack()
                    } label: {
                        Image(systemName: "arrow.left")
                    }
                    .circularButton(style: .circularLight(size: .small, isOnLightBackground: false))
                }
            }
    }
}

extension View {
    func backButton() -> some View {
        modifier(BackButtonModifier())
    }
}
