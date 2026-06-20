//
//  LoginScreen.swift
//  expense-manager
//
//  Created by Alvish on 01/01/26.
//

import SwiftUI

struct LoginScreen: View {
    @StateObject private var viewModel = LoginViewModel()
    @FocusState private var focusedField: Field?
    
    enum Field {
        case username, password
    }
    
    var body: some View {
        NavigationView {  // ← ADD THIS
            ZStack {
                // Background gradient
                
                ScrollView {
                    VStack(spacing: 24) {
                        Spacer()
                            .frame(height: 60)
                        
                        // Logo/App Name
                        VStack(spacing: 8) {
                            Image(systemName: "dollarsign.circle.fill")
                                .font(.system(size: 80))
                                .foregroundColor(.blue)
                            
                            Text("Expense Manager")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            Text("Track your expenses easily")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.bottom, 40)
                        
                        // Login Form
                        VStack(spacing: 20) {
                            // Email Field
                            CustomTextField(
                                title: "User Name",
                                text: $viewModel.username,
                                placeholder: "Enter your username",
                                keyboardType: .emailAddress,
                                errorMessage: viewModel.usernameError
                            )
                            .focused($focusedField, equals: .username)
                            .submitLabel(.next)
                            .onSubmit {
                                focusedField = .password
                            }
                            
                            // Password Field
                            CustomTextField(
                                title: "Password",
                                text: $viewModel.password,
                                placeholder: "Enter your password",
                                isSecure: true,
                                errorMessage: viewModel.passwordError
                            )
                            .focused($focusedField, equals: .password)
                            .submitLabel(.go)
                            .onSubmit {
                                if viewModel.isFormValid {
                                    viewModel.login()
                                }
                            }
                            
                            // Error message
                            if let error = viewModel.error {
                                HStack {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .foregroundColor(.red)
                                    Text(errorMessage(for: error))
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                            }
                            
                            // Login Button
                            PrimaryButton(
                                title: "Login",
                                action: viewModel.login,
                                isLoading: viewModel.isLoading,
                                isEnabled: viewModel.isFormValid
                            )
                            .padding(.top, 8)
                        }
                        .padding(.horizontal, 24)
                        
                        // Sign Up Link
                        HStack {
                            Text("Don't have an account?")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            NavigationLink("Sign Up") {
                                SignupScreen()
                            }
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        }
                        .padding(.top)
                        
                        Spacer()
                    }
                }
            }
            .navigationBarHidden(true)  // ← Hide navigation bar for clean look
        }
        .onTapGesture {
            focusedField = nil
        }
    }
    
    private func errorMessage(for error: ApiError) -> String {
        switch error {
        case .noInternet:
            return "No internet connection. Please check your network."
        case .jsonDecoding:
            return "Invalid response from server. Please try again."
        case .response:
            return "Invalid email or password. Please try again."
        case .invalidURL:
            return "Invalid request. Please contact support."
        }
    }
}

#Preview {
    LoginScreen()
}
