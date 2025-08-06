//
//  Pagination.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 28/07/2025.
//

import Foundation

struct Pagination: Decodable {
    let page: Int
    let pageSize: Int
    let totalItems: Int
    let totalPages: Int
    let hasNextPage: Bool
}
