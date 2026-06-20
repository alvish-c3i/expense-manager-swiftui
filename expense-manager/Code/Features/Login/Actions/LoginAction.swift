//
//  LoginAction.swift
//  expense-manager
//
//  Created by Alvish on 01/01/26.
//

import Foundation

struct LoginAction {
    let path = "/login"
    let method: HttpMethod = .post
    var parameters: LoginRequest
    
    func call() async throws -> LoginResponse {
        return try await ApiRequest<LoginRequest, LoginResponse>.call(
            path: path,
            method: method,
            authorized: false,
            parameters: parameters
        )
    }
}
