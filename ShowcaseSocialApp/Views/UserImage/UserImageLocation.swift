//
//  UserImageLocation.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 31/07/2025.
//

import Foundation

enum UserImageLocation {
    case post, profile, uploadPhoto

    var imageSize: CGFloat {
        switch self {
        case .post: 48
        case .profile: 120
        case .uploadPhoto: 140
        }
    }

    var paddingValue: CGFloat {
        switch self {
        case .post: 2
        case .profile: 4
        case .uploadPhoto: 6
        }
    }

    var iconSize: CGFloat {
        switch self {
        case .post: 24
        case .profile: 80
        case .uploadPhoto: 90
        }
    }

    var borderWidth: CGFloat {
        switch self {
        case .post: 1
        case .profile: 4
        case .uploadPhoto: 6
        }
    }
}
