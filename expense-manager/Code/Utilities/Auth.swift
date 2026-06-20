//
//  Auth.swift
//  hrms
//
//  Created by Alvish on 01/01/26.
//

import Foundation
import SwiftKeychainWrapper

class Auth: ObservableObject {
    struct Credentials {
        let accessToken: String?
        let refreshToken: String?
    }
    enum KeychainKey: String {
        case accessToken
        case refreshToken
    }
    static let shared: Auth = Auth()
    private let keychain: KeychainWrapper = KeychainWrapper.standard
    @Published var loggedIn: Bool = false
    
    private init() {
        loggedIn = hasAccessToken()
    }
    
    func getCredentials() -> Credentials {
        return Credentials(
            accessToken: keychain.string(forKey: KeychainKey.accessToken.rawValue),
            refreshToken: keychain.string(forKey: KeychainKey.refreshToken.rawValue)
        )
    }

    func setCredentials(accessToken: String, refreshToken: String) {
        keychain.set(accessToken, forKey: KeychainKey.accessToken.rawValue)
        keychain.set(refreshToken, forKey: KeychainKey.refreshToken.rawValue)
        loggedIn = true
    }
    
    func hasAccessToken() -> Bool {
        return getCredentials().accessToken != nil
    }
    func getRefreshToken() -> String? {
        return getCredentials().refreshToken
    }
    
    func getAccessToken() -> String? {
        return getCredentials().accessToken
    }
    
    func logout() {
        KeychainWrapper.standard.removeObject(forKey: KeychainKey.accessToken.rawValue)
        KeychainWrapper.standard.removeObject(forKey: KeychainKey.refreshToken.rawValue)
        loggedIn = false
    }
}
