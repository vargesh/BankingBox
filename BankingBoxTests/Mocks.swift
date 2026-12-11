//
//  Mocks.swift
//  BankingBoxTests
//

import Foundation
@testable import BankingBox

final class MockHTTPClient: HTTPClientProtocol, @unchecked Sendable {
    var result: Result<(Data, HTTPURLResponse), Error>
    private(set) var requestCount = 0
    private(set) var requestedURLs: [URL] = []

    init(result: Result<(Data, HTTPURLResponse), Error>) {
        self.result = result
    }

    func data(from url: URL) async throws -> (Data, HTTPURLResponse) {
        requestCount += 1
        requestedURLs.append(url)
        return try result.get()
    }
}

final class MockCustomerService: CustomerServiceProtocol, @unchecked Sendable {
    var result: Result<Customer, Error>
    private(set) var fetchCallCount = 0

    init(result: Result<Customer, Error>) {
        self.result = result
    }

    func fetchPrimaryCustomer() async throws -> Customer {
        fetchCallCount += 1
        return try result.get()
    }
}

enum TestFixtures {
    static let sampleCustomer = Customer(
        id: 1,
        name: "Leanne Graham",
        username: "Bret",
        email: "Sincere@april.biz",
        phone: "1-770-736-8031 x56442",
        website: "hildegard.org",
        address: Customer.Address(
            street: "Kulas Light",
            suite: "Apt. 556",
            city: "Gwenborough",
            zipcode: "92998-3874"
        ),
        company: Customer.Company(
            name: "Romaguera-Crona",
            catchPhrase: "Multi-layered client-server neural-net",
            bs: "harness real-time e-markets"
        )
    )

    static let usersJSON = Data(
        """
        [
          {
            "id": 1,
            "name": "Leanne Graham",
            "username": "Bret",
            "email": "Sincere@april.biz",
            "phone": "1-770-736-8031 x56442",
            "website": "hildegard.org",
            "address": {
              "street": "Kulas Light",
              "suite": "Apt. 556",
              "city": "Gwenborough",
              "zipcode": "92998-3874"
            },
            "company": {
              "name": "Romaguera-Crona",
              "catchPhrase": "Multi-layered client-server neural-net",
              "bs": "harness real-time e-markets"
            }
          },
          {
            "id": 2,
            "name": "Ervin Howell",
            "username": "Antonette",
            "email": "Shanna@melissa.tv"
          }
        ]
        """.utf8
    )

    static func httpResponse(url: URL, statusCode: Int = 200) -> HTTPURLResponse {
        HTTPURLResponse(
            url: url,
            statusCode: statusCode,
            httpVersion: "HTTP/1.1",
            headerFields: nil
        )!
    }
}
