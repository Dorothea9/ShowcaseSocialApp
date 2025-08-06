//
//  StorageRepositoryProtocol.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 29/07/2025.
//

import Foundation

protocol StorageRepositoryProtocol: Sendable {
    func saveItem<T: Codable & Sendable>(for key: String, value: T?) throws
    func getItem<T: Codable & Sendable>(for key: String, as type: T.Type) throws -> T?
    func removeItem(for key: String) throws
}
