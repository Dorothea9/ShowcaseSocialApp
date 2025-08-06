//
//  Post.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

struct Post: Identifiable, Decodable, Sendable {
    let id: String
    let text: String
    let createdAt: String
    let user: User
    var isLiked: Bool
    var numberOfLikes: Int

    var creationDate: Date {
        Constants.dateFormatter.date(from: createdAt) ?? Date()
    }

    enum CodingKeys: String, CodingKey {
        case id, createdAt, text, isLiked, numberOfLikes
        case user = "userSummary"
    }

    func withToggledLike() -> Post {
        Post(
            id: id,
            text: text,
            createdAt: createdAt,
            user: user,
            isLiked: !isLiked,
            numberOfLikes: isLiked ? numberOfLikes - 1 : numberOfLikes + 1
        )
    }
}
