//
//  LoginResponse.swift
//  expense-manager
//
//  Created by Alvish on 01/01/26.
//

import Foundation

struct LoginResponse: Decodable {
    let success: Bool
    let data: LoginResponseData
    let error: String?
}

struct LoginResponseData: Decodable {
    let accessToken: String
    let refreshToken: String
}
