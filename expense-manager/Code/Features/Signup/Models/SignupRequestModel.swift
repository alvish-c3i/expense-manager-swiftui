//
//  SignupRe.swift
//  expense-manager
//
//  Created by Alvish on 12/01/26.
//

import Foundation

struct SignupRequest: Encodable {
    let username: String
    let password: String
    let name: String
}
