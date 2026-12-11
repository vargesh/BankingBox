//
//  LoginViewModel.swift
//  BankingBox
//

import Foundation
import Observation

@Observable
@MainActor
final class LoginViewModel {
    var username: String = "" {
        didSet {
            if username != oldValue {
                errorMessage = nil
            }
        }
    }

    var password: String = "" {
        didSet {
            if password != oldValue {
                errorMessage = nil
            }
        }
    }

    var isPasswordVisible: Bool = false
    private(set) var errorMessage: String?

    private let authService: any AuthServiceProtocol

    init() {
        self.authService = MockAuthService()
    }

    init(authService: any AuthServiceProtocol) {
        self.authService = authService
    }

    func submitLogin() -> UserSession? {
        errorMessage = nil
        let credentials = LoginCredentials(username: username, password: password)

        do {
            let session = try authService.authenticate(credentials: credentials)
            // Clear sensitive password buffer after authenticated.
            password = ""
            return session
        } catch {
            errorMessage = error.localizedDescription
            return nil
        }
    }

    func fillDemoCredentials() {
        username = MockAuthService.demoUsername
        password = MockAuthService.demoPassword
        errorMessage = nil
    }
}
