//
//  NetworkingError.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

enum NetworkingError: Error {
    case decodingError
    case genericError(String)
    case badServerResponse
    case invalidStatusCode(Int)
    case failedToRefreshToken

    var errorMessageString: String {
        switch self {
        case .decodingError:
            "Encountered an error while decoding incoming server response"
        case .genericError(let message):
            message
        case .badServerResponse:
            "Bad server response"
        case .invalidStatusCode(let responseCode):
            "Invalid response code encountered from the server - expected 200, received \(responseCode)"
        case .failedToRefreshToken:
            "Failed to refresh token"
        }
    }
}
