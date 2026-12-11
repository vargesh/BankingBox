//
//  AuthModels.swift
//  BankingBox
//

import Foundation

struct LoginCredentials: Sendable {
    let username: String
    let password: String
}

struct UserSession: Equatable, Sendable {
    let username: String
    let authenticatedAt: Date
}

enum AuthError: LocalizedError, Equatable, Sendable {
    case emptyUsername
    case emptyPassword
    case usernameTooShort(minimumLength: Int)
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter your username."
        case .emptyPassword:
            return "Please enter your password."
        case .usernameTooShort(let minimumLength):
            return "Username must be at least \(minimumLength) characters."
        case .invalidCredentials:
            return "Invalid username or password. Please check your credentials and try again."
        }
    }
}
