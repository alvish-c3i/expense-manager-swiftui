//
//  SignupViewModel.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import Foundation

class SignupViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var error: ApiError?
    @Published var isLoading: Bool = false
    
    // Validation properties
    @Published var nameError: String? = nil
    @Published var usernameError: String? = nil
    @Published var passwordError: String? = nil
    @Published var confirmPasswordError: String? = nil
    
    // Computed property for form validation
    var isFormValid: Bool {
        !name.isEmpty &&
        !username.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        nameError == nil &&
        usernameError == nil &&
        passwordError == nil &&
        confirmPasswordError == nil &&
        password == confirmPassword
    }
    
    init() {
        // Observe name changes for validation
        $name
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { name in
                self.validateName(name)
            }
            .assign(to: &$nameError)
        
        // Observe username changes for validation
        $username
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { userName in
                self.validateUsername(self.username)
            }
            .assign(to: &$usernameError)
        
        // Observe password changes for validation
        $password
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { password in
                self.validatePassword(password)
            }
            .assign(to: &$passwordError)
        
        // Observe confirm password changes
        $confirmPassword
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .map { confirmPassword in
                self.validateConfirmPassword(confirmPassword)
            }
            .assign(to: &$confirmPasswordError)
    }
    
    private func validateName(_ name: String) -> String? {
        if name.isEmpty {
            return nil
        }
        if name.count < 2 {
            return "Name must be at least 2 characters"
        }
        return nil
    }
    
    private func validateUsername(_ username: String) -> String? {
        if username.isEmpty {
            return nil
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
    
    private func validateConfirmPassword(_ confirmPassword: String) -> String? {
        if confirmPassword.isEmpty {
            return nil
        }
        if confirmPassword != password {
            return "Passwords do not match"
        }
        return nil
    }
    
    func signup() {
        // Clear previous errors
        error = nil
        nameError = nil
        usernameError = nil
        passwordError = nil
        confirmPasswordError = nil
        
        // Validate before submitting
        nameError = validateName(name)
        usernameError = validateUsername(username)
        passwordError = validatePassword(password)
        confirmPasswordError = validateConfirmPassword(confirmPassword)
        
        guard isFormValid else {
            return
        }
        
        isLoading = true
        
        Task { @MainActor in
            do {
                let response = try await SignupAction(
                    parameters: SignupRequest(
                        username: self.username,
                        password: self.password,
                        name: self.name
                    )
                ).call()
                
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
