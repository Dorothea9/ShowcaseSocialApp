//
//  NoPostsView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import SwiftUI

struct NoPostsView: View {
    let context: PostsListContext
    let onCreatePost: (() -> Void)?

    init(context: PostsListContext, onCreatePost: (() -> Void)? = nil) {
        self.context = context
        self.onCreatePost = onCreatePost
    }

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "cup.and.saucer")
                .font(.system(size: 48))
                .foregroundColor(.mutedText)

            Text(context.noPostsTitle)
                .font(.cardTitle)
                .foregroundColor(.primaryText)

            Text(context.noPostsSubtitle)
                .font(.postContent)
                .foregroundColor(.mutedText)
                .multilineTextAlignment(.center)

            if context.showCreateButton, let onCreatePost = onCreatePost {
                Button(action: onCreatePost) {
                    Text("Share Your Coffee")
                        .font(.buttonPrimary)
                        .foregroundColor(.secondaryBackground)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.activeBackground)
                        )
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.primaryBackground)
    }
}
