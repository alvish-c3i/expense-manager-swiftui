//
//  SignupAction.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import Foundation

struct SignupAction {
    let path = "/signup"
    let method: HttpMethod = .post
    var parameters: SignupRequest
    
    func call() async throws -> SignupResponse {
        return try await ApiRequest<SignupRequest, SignupResponse>.call(
            path: path,
            method: .post,
            authorized: false,
            parameters: parameters
        )
    }
}
