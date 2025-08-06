//
//  StorageError.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 29/07/2025.
//

import Foundation

enum StorageError: Error, Sendable {
    case encodingFailed
    case decodingFailed
    case keychainOperationFailed(OSStatus)
    case itemNotFound
}
