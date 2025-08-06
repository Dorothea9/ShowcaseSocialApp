//
//  LogoutRequest.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 01/08/2025.
//

import Foundation

struct LogoutRequest: Encodable, Sendable {
    let refreshToken: String
}
