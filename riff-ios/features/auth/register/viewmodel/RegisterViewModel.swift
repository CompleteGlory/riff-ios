// MARK: - RegisterViewModel.swift

import SwiftUI
import Combine

@MainActor
final class RegisterViewModel: ObservableObject {
    
    // MARK: - Form Fields
    @Published var fullname: String = ""
    @Published var email: String    = ""
    @Published var password: String = ""
    @Published var username: String = ""
    
    // MARK: - State
    @Published var submitted: Bool       = false
    @Published var isLoading: Bool       = false
    @Published var navigateToHome: Bool  = false
    @Published var errorMessage: String? = nil
    
    // MARK: - Validation States
    var fullnameState: FieldState {
        guard submitted else { return .idle }
        return fullname.isEmptyOrWhiteSpace ? .error : .valid
    }
    var usernameState: FieldState {
        guard submitted else { return .idle }
        return username.isEmptyOrWhiteSpace ? .error : .valid
    }
    var emailState: FieldState {
        guard submitted else { return .idle }
        if email.isEmptyOrWhiteSpace || !email.isValidEmail { return .error }
        return .valid
    }
    var passwordState: FieldState {
        guard submitted else { return .idle }
        if password.isEmptyOrWhiteSpace || !password.isValidPassword { return .error }
        return .valid
    }
    
    // MARK: - Error Messages
    var fullnameError: String? {
        guard submitted else { return nil }
        return fullname.isEmptyOrWhiteSpace ? "Please enter your full name" : nil
    }
    var usernameError: String? {
        guard submitted else { return nil }
        return username.isEmptyOrWhiteSpace ? "Please enter a username" : nil
    }
    var emailError: String? {
        guard submitted else { return nil }
        if email.isEmptyOrWhiteSpace { return "Please enter your email address" }
        if !email.isValidEmail       { return "Please enter a valid email address" }
        return nil
    }
    var passwordError: String? {
        guard submitted else { return nil }
        if password.isEmptyOrWhiteSpace  { return "Please enter your password" }
        if !password.isValidPassword     { return "Password must be at least 8 characters" }
        return nil
    }
    
    // MARK: - Form Validity
    var isFormValid: Bool {
        !fullname.isEmptyOrWhiteSpace &&
        !username.isEmptyOrWhiteSpace &&
        !email.isEmptyOrWhiteSpace    &&
        email.isValidEmail            &&
        !password.isEmptyOrWhiteSpace &&
        password.isValidPassword
    }
    
    // MARK: - Actions
    func register() {
        submitted    = true
        errorMessage = nil
        guard isFormValid else { return }
        
        isLoading = true
        Task {
            do {
                let req = RegisterRequestModel(
                    email:     email,
                    password:  password,
                    full_name: fullname,
                    username:  username
                )
                try await AuthService.shared.register(request: req)
                print("✅ Registration successful")
                print("🔑 Access Token: \(TokenManager.shared.accessToken ?? "nil")")
                print("🔄 Refresh Token: \(TokenManager.shared.refreshToken ?? "nil")")
                navigateToHome = true
            } catch let error as NetworkError {
                errorMessage = error.errorDescription
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}
