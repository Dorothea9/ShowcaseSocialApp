//
//  UserDefaultsRepository.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import Foundation

struct UserDefaultsRepository: StorageRepositoryProtocol {
    private nonisolated(unsafe) let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func saveItem<T: Codable & Sendable>(for key: String, value: T?) throws {
        if let value {
            guard let encodedItem = try? JSONEncoder().encode(value) else {
                throw StorageError.encodingFailed
            }
            userDefaults.set(encodedItem, forKey: key)
        } else {
            userDefaults.removeObject(forKey: key)
        }
    }

    func getItem<T: Codable & Sendable>(for key: String, as type: T.Type) throws -> T? {
        guard let data = userDefaults.data(forKey: key) else { return nil }

        guard let value = try? JSONDecoder().decode(T.self, from: data) else {
            throw StorageError.decodingFailed
        }

        return value
    }

    func removeItem(for key: String) throws {
        userDefaults.removeObject(forKey: key)
    }
}
