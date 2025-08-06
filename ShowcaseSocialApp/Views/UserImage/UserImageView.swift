//
//  UserImageView.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import SwiftUI

struct UserImageView: View {
    let imageData: Data?
    let imageURL: URL?
    let imageLocation: UserImageLocation

    init(imageData: Data? = nil, imageURL: URL?, imageLocation: UserImageLocation) {
        self.imageData = imageData
        self.imageURL = imageURL
        self.imageLocation = imageLocation
    }

    var body: some View {
        Group {
            if let imageData, let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    default:
                        ZStack {
                            Circle()
                                .fill(Color.tertiaryBackground)

                            Image(systemName: "person")
                                .font(.system(size: imageLocation.iconSize))
                                .foregroundColor(.mutedText)
                        }
                    }
                }
            }
        }
        .frame(width: imageLocation.imageSize, height: imageLocation.imageSize)
        .clipShape(Circle())
        .overlay(
            Circle()
                .coffeeStroke(lineWidth: imageLocation.borderWidth)
        )
    }
}

#Preview("In Post") {
    VStack(spacing: 20) {
        UserImageView(
            imageURL: URL(string: "https://randomuser.me/api/portraits/women/43.jpg"),
            imageLocation: .post
        )

        UserImageView(
            imageURL: nil,
            imageLocation: .post
        )
    }
    .padding()
    .background(Color.primaryBackground)
}

#Preview("In Profile") {
    VStack(spacing: 20) {
        UserImageView(
            imageURL: URL(string: "https://randomuser.me/api/portraits/women/43.jpg"),
            imageLocation: .profile
        )

        UserImageView(
            imageURL: nil,
            imageLocation: .profile
        )
    }
    .padding()
    .background(Color.primaryBackground)
}
