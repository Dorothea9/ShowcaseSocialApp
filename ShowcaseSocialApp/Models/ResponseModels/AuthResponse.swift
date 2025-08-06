//
//  AuthResponse.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

struct AuthResponse: Decodable {
    let accessToken: String
    let refreshToken: String
    let user: User
}

struct RefreshTokenResponse: Decodable {
    let accessToken: String
}
