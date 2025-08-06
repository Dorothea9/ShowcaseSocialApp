//
//  Shape+.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 05/08/2025.
//

import SwiftUI

extension Shape {
    func coffeeStroke(lineWidth: CGFloat) -> some View {
        stroke(
            LinearGradient(
                colors: [CoffeeTheme.mediumRoast.opacity(0.3), CoffeeTheme.lightRoast.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            lineWidth: lineWidth
        )
    }
}
