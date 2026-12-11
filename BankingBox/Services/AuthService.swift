//
//  AuthService.swift
//  BankingBox
//

import Foundation

protocol AuthServiceProtocol: Sendable {
    func authenticate(credentials: LoginCredentials) throws -> UserSession
}

/// Mock authentication service for demo banking login.
struct MockAuthService: AuthServiceProtocol {
    static let demoUsername = "testuser"
    static let demoPassword = "Password123"
    private let minimumUsernameLength = 3

    func authenticate(credentials: LoginCredentials) throws -> UserSession {
        let trimmedUsername = credentials.username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedUsername.isEmpty else {
            throw AuthError.emptyUsername
        }

        guard trimmedUsername.count >= minimumUsernameLength else {
            throw AuthError.usernameTooShort(minimumLength: minimumUsernameLength)
        }

        guard !credentials.password.isEmpty else {
            throw AuthError.emptyPassword
        }

        guard trimmedUsername == Self.demoUsername,
              credentials.password == Self.demoPassword else {
            throw AuthError.invalidCredentials
        }

        return UserSession(username: trimmedUsername, authenticatedAt: Date())
    }
}
