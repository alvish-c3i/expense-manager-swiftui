//
//  LoginRequest.swift
//  expense-manager
//
//  Created by Alvish on 01/01/26.
//

import Foundation

struct LoginRequest: Encodable {
    let username: String?
    let password: String?
}
