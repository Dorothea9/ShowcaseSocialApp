//
//  LoadMorePostsView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import SwiftUI

struct LoadMorePostsView: View {
    @State private var isAnimating = false

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "cup.and.saucer.fill")
                .font(.system(size: 24))
                .foregroundColor(.activeBackground)
                .scaleEffect(isAnimating ? 1.1 : 0.9)
                .animation(
                    .easeInOut(duration: 1.0)
                    .repeatForever(autoreverses: true),
                    value: isAnimating
                )

            Text("Brewing more posts...")
                .font(.helperText)
                .foregroundColor(.mutedText)
        }
        .padding(.vertical, 24)
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    LoadMorePostsView()
}
