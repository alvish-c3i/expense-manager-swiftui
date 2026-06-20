//
//  SignupResponse.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import Foundation

struct SignupResponse: Decodable {
    let success: Bool
    let data: SignupResponseData
    let error: String?
}

struct SignupResponseData: Decodable {
    let accessToken: String
    let refreshToken: String
    let user: UserData?
}

struct UserData: Decodable {
    let id: String
    let name: String
    let username: String
}
