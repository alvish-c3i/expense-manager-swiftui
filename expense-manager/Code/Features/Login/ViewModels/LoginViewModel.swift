//
//  LoginViewModel.swift (Enhanced)
//  expense-manager
//
//  Created by Alvish on 01/01/26.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var error: ApiError?
    @Published var isLoading: Bool = false
    
    // Validation properties
    @Published var usernameError: String? = nil
    @Published var passwordError: String? = nil
    
    // Computed property for form validation
    var isFormValid: Bool {
        !username.isEmpty && !password.isEmpty && usernameError == nil && usernameError == nil
    }
    
    init() {
        // Observe email changes for validation
        $username
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { username in
                self.validateUsername(username)
            }
            .assign(to: &$usernameError)
        
        // Observe password changes for validation
        $password
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { password in
                self.validatePassword(password)
            }
            .assign(to: &$passwordError)
    }
    
    private func validateUsername(_ email: String) -> String? {
        if email.isEmpty {
            return nil // Don't show error for empty field
        }
        
        return nil
    }
    
    private func validatePassword(_ password: String) -> String? {
        if password.isEmpty {
            return nil
        }
        
        if password.count < 6 {
            return "Password must be at least 6 characters"
        }
        
        return nil
    }
    
    func login() {
        // Clear previous errors
        error = nil
        usernameError = nil
        passwordError = nil
        
        // Validate before submitting
        usernameError = validateUsername(username)
        passwordError = validatePassword(password)
        
        guard isFormValid else {
            return
        }
        
        isLoading = true
        
        Task { @MainActor in
            do {
                let response = try await LoginAction(
                    parameters: LoginRequest(
                        username: self.username,
                        password: self.password
                    )
                ).call()
                print("RESPONSE", response)
                if response.success {
                    Auth.shared.setCredentials(
                        accessToken: response.data.accessToken,
                        refreshToken: response.data.refreshToken
                    )
                } else {
                    self.error = .response
                }
            } catch let apiError as ApiError {
                self.error = apiError
            } catch {
                self.error = .response
            }
            
            self.isLoading = false
        }
    }
}
