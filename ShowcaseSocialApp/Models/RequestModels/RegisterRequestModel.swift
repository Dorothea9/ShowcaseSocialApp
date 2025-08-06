//
//  RegisterRequestModel.swift
//  ShowcaseSocialApp
//
//  Created by Dorota Belanová on 30/07/2025.
//

import Foundation

struct RegisterRequestModel: Encodable {
    let email: String
    let firstName: String
    let lastName: String
    let password: String
}
