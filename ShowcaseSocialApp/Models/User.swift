//
//  User.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: String
    let firstName: String
    let lastName: String
    let profilePhotoURLString: String?

    enum CodingKeys: String, CodingKey {
        case id, firstName, lastName
        case profilePhotoURLString = "profilePhotoUrl"
    }

    var fullName: String {
        "\(firstName) \(lastName)"
    }

    var profilePhotoUrl: URL? {
        guard let profilePhotoURLString else { return nil }
        return URL(string: Constants.baseURLString + profilePhotoURLString)
    }
}
