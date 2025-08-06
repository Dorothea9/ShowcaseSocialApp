//
//  Constants.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import Foundation

struct Constants {

    static let baseURLString = "http://localhost:8080"

    static let postCharacterLimit = 250

    static let dateFormatter: DateFormatter = {
        var dateFormatter = DateFormatter()
        dateFormatter.locale = Locale.current
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss'Z'"
        return dateFormatter
    }()

    struct Design {
        static let cornerRadius: CGFloat = 24
    }
}
