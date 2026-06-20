//
//  SignupScreen.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct SignupScreen: View {
    @StateObject private var viewModel = SignupViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        // ← Remove NavigationView from here!
        ScrollView {
            VStack(spacing: 10) {
                Spacer()
                    .frame(height: 40)
                
                // Logo/App Name
                VStack(spacing: 8) {
                    Image(systemName: "dollarsign.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("Expense Manager")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Create your account")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 20)
                
                // Signup Form
                VStack(spacing: 16) {
                    // Name Field
                    CustomTextField(
                        title: "Name",
                        text: $viewModel.name,
                        placeholder: "Enter your name",
                        errorMessage: viewModel.nameError
                    )
                    
                    // Email Field
                    CustomTextField(
                        title: "User Name",
                        text: $viewModel.username,
                        placeholder: "Enter your username",
                        keyboardType: .emailAddress,
                        errorMessage: viewModel.usernameError
                    )
                    
                    // Password Field
                    CustomTextField(
                        title: "Password",
                        text: $viewModel.password,
                        placeholder: "Enter your password",
                        isSecure: true,
                        errorMessage: viewModel.passwordError
                    )
                    
                    // Confirm Password Field
                    CustomTextField(
                        title: "Confirm Password",
                        text: $viewModel.confirmPassword,
                        placeholder: "Confirm your password",
                        isSecure: true,
                        errorMessage: viewModel.confirmPasswordError
                    )
                    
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
                    
                    // Signup Button
                    PrimaryButton(
                        title: "Sign Up",
                        action: viewModel.signup,
                        isLoading: viewModel.isLoading,
                        isEnabled: viewModel.isFormValid
                    )
                    .padding(.top, 8)
                }
                
                // Login Link
                HStack {
                    Text("Already have an account?")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Button("Login") {
                        dismiss()
                    }
                    .font(.subheadline)
                    .fontWeight(.semibold)
                }
                .padding(.top)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Sign Up")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func errorMessage(for error: ApiError) -> String {
        switch error {
        case .noInternet:
            return "No internet connection. Please check your network."
        case .jsonDecoding:
            return "Invalid response from server. Please try again."
        case .response:
            return "Signup failed. Email might already be registered."
        case .invalidURL:
            return "Invalid request. Please contact support."
        }
    }
}

#Preview {
    SignupScreen()
}
