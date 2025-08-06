//
//  KeychainRepository.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 29/07/2025.
//

import Foundation

struct KeychainRepository: StorageRepositoryProtocol {
    private let service: String
    private let accessGroup: String?

    init(service: String, accessGroup: String? = nil) {
        self.service = service
        self.accessGroup = accessGroup
    }

    func saveItem<T: Codable & Sendable>(for key: String, value: T?) throws {
        if let value {
            try performSave(key: key, value: value)
        } else {
            try performRemove(key: key)
        }
    }

    func getItem<T: Codable & Sendable>(for key: String, as type: T.Type) throws -> T? {
        try performGet(key: key, as: type)
    }

    func removeItem(for key: String) throws {
        try performRemove(key: key)
    }
}

private extension KeychainRepository {
    func performSave<T: Codable & Sendable>(key: String, value: T) throws {
        guard let data = try? JSONEncoder().encode(value) else {
            throw StorageError.encodingFailed
        }

        var query = getBasicQuery(for: key)
        let updateDictionary = [kSecValueData: data] as CFDictionary

        let updateStatus = SecItemUpdate(query as CFDictionary, updateDictionary)

        if updateStatus == errSecItemNotFound { // TODO: what is the difference here between errSecItemNotFound and errSecNoSuchAttr ?????
            // Add item, as it doesn't exist yet
            query[kSecValueData] = data
            let addStatus = SecItemAdd(query as CFDictionary, nil)

            guard addStatus == errSecSuccess else {
                throw StorageError.keychainOperationFailed(addStatus)
            }
        } else if updateStatus != errSecSuccess {
            throw StorageError.keychainOperationFailed(updateStatus)
        }
    }

    func performGet<T: Codable & Sendable>(key: String, as type: T.Type) throws -> T? {
        var query = getBasicQuery(for: key)
        query[kSecReturnData] = true
        query[kSecMatchLimitOne] = true

        var dataRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataRef)

        if status == errSecItemNotFound {
            return nil
        }

        guard status == errSecSuccess else {
            throw StorageError.keychainOperationFailed(status)
        }

        guard let data = dataRef as? Data, let value = try? JSONDecoder().decode(T.self, from: data) else {
            throw StorageError.decodingFailed
        }

        return value
    }

    func performRemove(key: String) throws {
        let query = getBasicQuery(for: key)
        let status = SecItemDelete(query as CFDictionary)

        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw StorageError.keychainOperationFailed(status)
        }
    }

    func getBasicQuery(for key: String) -> [CFString: Any] {
        var query: [CFString: Any] = [
            kSecAttrService: service,
            kSecAttrAccount: key,
            kSecClass: kSecClassGenericPassword
        ]

        if let accessGroup = accessGroup {
            query[kSecAttrAccessGroup] = accessGroup // TODO: check what is this?
        }

        return query
    }
}
