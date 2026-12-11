//
//  NetworkError.swift
//  BankingBox
//

import Foundation

/// Typed errors produced by the networking and customer retrieval layers.
enum NetworkError: LocalizedError, Equatable, Sendable {
    case invalidURL
    case transportFailure(String)
    case invalidResponse
    case unacceptableStatusCode(Int)
    case decodingFailure(String)
    case emptyCustomerDirectory

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The service endpoint URL is invalid."
        case .transportFailure(let message):
            return "Unable to reach the server. \(message)"
        case .invalidResponse:
            return "Received an invalid response from the server."
        case .unacceptableStatusCode(let statusCode):
            return "The server returned an unexpected status code (\(statusCode))."
        case .decodingFailure:
            return "We couldn't process the customer data returned by the server."
        case .emptyCustomerDirectory:
            return "No customer profiles were returned by the server."
        }
    }
}
