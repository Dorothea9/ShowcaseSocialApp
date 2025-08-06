//
//  View+.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 02/08/2025.
//

import SwiftUI

extension View {
    func hidden(_ shouldHide: Bool) -> some View {
        opacity(shouldHide ? 0 : 1)
    }

    func coffeeShadow() -> some View {
        shadow(color: CoffeeTheme.shadow, radius: 3, x: 0, y: 2)
    }

    func coffeeNavigationBar(title: String) -> some View {
        navigationBarTitle(title, displayMode: .inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(Color.primaryBackground, for: .navigationBar)
    }
}
