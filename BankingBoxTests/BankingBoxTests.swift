//
//  BankingBoxTests.swift
//  BankingBoxTests
//

import Foundation
import Testing
@testable import BankingBox

@Suite("Authentication & Login Validation")
struct AuthServiceTests {
    private let authService = MockAuthService()

    @Test("Valid mock credentials succeed and return an active session")
    func validCredentialsSucceed() throws {
        let credentials = LoginCredentials(
            username: "testuser",
            password: "Password123"
        )

        let session = try authService.authenticate(credentials: credentials)

        #expect(session.username == "testuser")
    }

    @Test("Whitespace around valid username is trimmed during authentication")
    func trimmedValidUsernameSucceeds() throws {
        let credentials = LoginCredentials(
            username: "  testuser  ",
            password: "Password123"
        )

        let session = try authService.authenticate(credentials: credentials)

        #expect(session.username == "testuser")
    }

    @Test("Empty username fails with emptyUsername validation error")
    func emptyUsernameReturnsError() {
        let credentials = LoginCredentials(username: "   ", password: "Password123")

        #expect(throws: AuthError.emptyUsername) {
            try authService.authenticate(credentials: credentials)
        }
    }

    @Test("Empty password fails with emptyPassword validation error")
    func emptyPasswordReturnsError() {
        let credentials = LoginCredentials(username: "testuser", password: "")

        #expect(throws: AuthError.emptyPassword) {
            try authService.authenticate(credentials: credentials)
        }
    }

    @Test("Invalid password fails with invalidCredentials error")
    func invalidPasswordReturnsError() {
        let credentials = LoginCredentials(username: "testuser", password: "WrongPassword")

        #expect(throws: AuthError.invalidCredentials) {
            try authService.authenticate(credentials: credentials)
        }
    }

    @Test("LoginViewModel surfaces validation error and clears password after success")
    @MainActor
    func loginViewModelStateTransitions() {
        let viewModel = LoginViewModel(authService: authService)

        viewModel.username = "testuser"
        viewModel.password = "wrong"
        let failedSession = viewModel.submitLogin()

        #expect(failedSession == nil)
        #expect(viewModel.errorMessage == AuthError.invalidCredentials.errorDescription)

        viewModel.password = "Password123"
        let succeededSession = viewModel.submitLogin()

        #expect(succeededSession?.username == "testuser")
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.password.isEmpty)
    }
}
