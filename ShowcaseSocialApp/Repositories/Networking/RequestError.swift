//
//  RequestError.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

enum RequestError: Error {
    case invalidBaseURLString(String)
    case invalidURL(URL)
    case nilComponentsURL

    var errorMessageString: String {
        switch self {
        case let .invalidBaseURLString(baseURLString):
            "Invalid base URL string - \(baseURLString)"
        case let .invalidURL(url):
            "Invalid URL - \(url)"
        case .nilComponentsURL:
            "Components URL is nil"
        }
    }
}
