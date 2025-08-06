//
//  PostView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import SwiftUI

struct PostView: View {
    let post: Post
    let onUserTapped: (() -> Void)?
    let onLikeTapped: (() -> Void)

    @State private var isLikePressed: Bool = false

    init(
        post: Post,
        onUserTapped: (() -> Void)? = nil,
        onLikeTapped: @escaping (() -> Void)
    ) {
        self.post = post
        self.onUserTapped = onUserTapped
        self.onLikeTapped = onLikeTapped
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            userInfo

            postContent
                .padding(.top, 8)

            likeSection
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: Constants.Design.cornerRadius)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.secondaryBackground,
                            CoffeeTheme.cream
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: Constants.Design.cornerRadius)
                .coffeeStroke(lineWidth: 3) // TODO: should change this to be in extension
        )
    }

    private var userInfo: some View {
        HStack(spacing: 16) {
            UserImageView(imageURL: post.user.profilePhotoUrl, imageLocation: .post)
                .onTapGesture {
                    onUserTapped?()
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(post.user.fullName)
                    .font(.username)
                    .foregroundColor(.primaryText)
                    .onTapGesture {
                        onUserTapped?()
                    }

                Text(post.creationDate.timeAgo)
                    .font(.helperText)
                    .foregroundColor(.mutedText)
            }
        }
    }

    private var postContent: some View {
        Text(post.text)
            .font(.postContent)
            .foregroundColor(.primaryText)
            .lineLimit(nil)
            .lineSpacing(4)
    }

    private var likeSection: some View {
        HStack(spacing: 8) {
            Spacer()

            Button {
                onLikeTapped()
            } label: {
                Image(systemName: post.isLiked ? "cup.and.saucer.fill" : "cup.and.saucer")
            }
            .circularButton(
                style: post.isLiked
                    ? .circularDark(size: .medium)
                    : .circularLight(size: .medium, isOnLightBackground: true)
            )

            if post.numberOfLikes > 0 {
                Text("\(post.numberOfLikes)")
                    .font(.counter)
                    .fontWeight(.medium)
                    .foregroundColor(.mutedText)
                    .contentTransition(.numericText())
                    .animation(.easeInOut(duration: 0.3), value: post.numberOfLikes)
            }
        }
    }
}

#Preview {
    let post = Post(
        id: UUID().uuidString,
        text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.", // swiftlint:disable:this line_length
        createdAt: "2025-06-25T14:32:18Z",
        user: User(
            id: UUID().uuidString,
            firstName: "Dori",
            lastName: "Belanova",
            profilePhotoURLString: nil
        ),
        isLiked: true,
        numberOfLikes: 3
    )

    PostView(
        post: post,
        onUserTapped: {
            print("User tapped: \(post.user.fullName)")
        },
        onLikeTapped: {
            print("Like tapped")
        }
    )
    .padding()
    .background(Color.primaryBackground)
}
