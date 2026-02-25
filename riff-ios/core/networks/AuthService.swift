// MARK: - AuthService.swift

import Foundation

protocol AuthServiceProtocol {
    func register(request: RegisterRequestModel) async throws
}

final class AuthService: AuthServiceProtocol {
    static let shared = AuthService()
    private init() {}
    
    func register(request: RegisterRequestModel) async throws {
        try await NetworkClient.shared.requestEmpty(
            endpoint: NetworkConstants.Auth.signUp,
            method: "POST",
            body: request
        )
    }
}
