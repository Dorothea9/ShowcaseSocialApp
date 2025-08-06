//
//  PostsResponse.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

struct PostsResponse: Decodable {
    let posts: [Post]
    let pagination: Pagination
}
