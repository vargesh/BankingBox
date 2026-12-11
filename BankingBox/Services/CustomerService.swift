//
//  CustomerService.swift
//  BankingBox
//

import Foundation

protocol CustomerServiceProtocol: Sendable {
    func fetchPrimaryCustomer() async throws -> Customer
}

/// Get customer profile data from JSON API (`GET /users`)
/// only selects the first user as the mock signed-in customer.
struct RemoteCustomerService: CustomerServiceProtocol {
    static let defaultEndpoint = URL(string: "https://jsonplaceholder.typicode.com/users")

    private let httpClient: any HTTPClientProtocol
    private let endpoint: URL?
    private let decoder: JSONDecoder

    init(
        httpClient: any HTTPClientProtocol = AlamofireHTTPClient(),
        endpoint: URL? = RemoteCustomerService.defaultEndpoint,
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.httpClient = httpClient
        self.endpoint = endpoint
        self.decoder = decoder
    }

    func fetchPrimaryCustomer() async throws -> Customer {
        guard let url = endpoint else {
            throw NetworkError.invalidURL
        }

        let (data, _) = try await httpClient.data(from: url)

        let customers: [Customer]
        do {
            customers = try decoder.decode([Customer].self, from: data)
        } catch {
            throw NetworkError.decodingFailure(error.localizedDescription)
        }

        guard let primaryCustomer = customers.first else {
            throw NetworkError.emptyCustomerDirectory
        }

        return primaryCustomer
    }
}
