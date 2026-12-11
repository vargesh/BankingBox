//
//  HomeViewModelTests.swift
//  BankingBoxTests
//

import Foundation
import Testing
@testable import BankingBox

@Suite("Customer Retrieval & Account Summary")
struct HomeViewModelTests {
    @Test("RemoteCustomerService decodes users and returns the first customer")
    func remoteCustomerServiceReturnsFirstUser() async throws {
        let url = try #require(RemoteCustomerService.defaultEndpoint)
        let mockHTTP = await MockHTTPClient(
            result: .success((TestFixtures.usersJSON, TestFixtures.httpResponse(url: url)))
        )
        let service = await RemoteCustomerService(httpClient: mockHTTP)

        let customer = try await service.fetchPrimaryCustomer()

        #expect(mockHTTP.requestCount == 1)
        #expect(customer == TestFixtures.sampleCustomer)
    }

    @Test("RemoteCustomerService throws emptyCustomerDirectory when response array is empty")
    func remoteCustomerServiceEmptyArrayFails() async throws {
        let url = try #require(RemoteCustomerService.defaultEndpoint)
        let mockHTTP = await MockHTTPClient(
            result: .success((Data("[]".utf8), TestFixtures.httpResponse(url: url)))
        )
        let service = await RemoteCustomerService(httpClient: mockHTTP)

        await #expect(throws: NetworkError.emptyCustomerDirectory) {
            try await service.fetchPrimaryCustomer()
        }
    }

    @Test("HomeViewModel loads customer and mocked accounts, and avoids repeat network calls")
    @MainActor
    func homeViewModelLoadsOnceAndAvoidsRepeatCalls() async {
        let mockService = MockCustomerService(result: .success(TestFixtures.sampleCustomer))
        let viewModel = HomeViewModel(
            customerService: mockService,
            accountProvider: MockAccountProvider()
        )

        await viewModel.loadIfNeeded()

        #expect(mockService.fetchCallCount == 1)
        #expect(viewModel.customer == TestFixtures.sampleCustomer)
        #expect(viewModel.accounts.count >= 2)
        #expect(viewModel.totalBalance > 0)

        // Simulate switching tabs and returning to Home.
        await viewModel.loadIfNeeded()

        #expect(mockService.fetchCallCount == 1)
    }

    @Test("HomeViewModel transitions to failed state on API error and recovers on refresh")
    @MainActor
    func homeViewModelFailureAndRetry() async {
        let mockService = MockCustomerService(
            result: .failure(NetworkError.unacceptableStatusCode(503))
        )
        let viewModel = HomeViewModel(
            customerService: mockService,
            accountProvider: MockAccountProvider()
        )

        await viewModel.loadIfNeeded()

        if case .failed(let message) = viewModel.state {
            #expect(message.contains("503"))
        } else {
            Issue.record("Expected failed state when customer service throws.")
        }

        // Simulate user tapping Retry after connectivity recovers.
        mockService.result = .success(TestFixtures.sampleCustomer)
        await viewModel.refresh()

        #expect(mockService.fetchCallCount == 2)
        #expect(viewModel.customer == TestFixtures.sampleCustomer)
        #expect(viewModel.accounts.count >= 2)
    }
}
