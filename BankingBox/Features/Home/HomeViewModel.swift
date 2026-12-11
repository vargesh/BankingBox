//
//  HomeViewModel.swift
//  BankingBox
//

import Foundation
import Observation

@Observable
@MainActor
final class HomeViewModel {
    enum LoadState: Equatable {
        case idle
        case loading
        case loaded(customer: Customer, accounts: [BankAccount], transactions: [BankTransaction])
        case failed(String)
    }

    private(set) var state: LoadState = .idle
    private(set) var networkRequestCount: Int = 0

    private let customerService: any CustomerServiceProtocol
    private let accountProvider: any AccountProviderProtocol
    private var loadTask: Task<Void, Never>?

    init(
        customerService: any CustomerServiceProtocol = RemoteCustomerService(),
        accountProvider: any AccountProviderProtocol = MockAccountProvider()
    ) {
        self.customerService = customerService
        self.accountProvider = accountProvider
    }

    var customer: Customer? {
        if case .loaded(let customer, _, _) = state {
            return customer
        }
        return nil
    }

    var accounts: [BankAccount] {
        if case .loaded(_, let accounts, _) = state {
            return accounts
        }
        return []
    }

    var transactions: [BankTransaction] {
        if case .loaded(_, _, let transactions) = state {
            return transactions
        }
        return []
    }

    var totalBalance: Decimal {
        accounts.reduce(Decimal.zero) { $0 + $1.balance }
    }

    /// Loads customer and account summary only once unless explicitly refreshed.
    func loadIfNeeded() async {
        guard case .idle = state else { return }
        await loadData()
    }

    /// Forces a reload from the remote Users API (e.g., retry after failure or pull-to-refresh).
    func refresh() async {
        await loadData()
    }

    private func loadData() async {
        // Coalesce concurrent requests if a load is already in flight.
        if let loadTask {
            await loadTask.value
            return
        }

        let task = Task { @MainActor in
            if case .loaded = state {
                // Keep existing content visible during pull-to-refresh.
            } else {
                state = .loading
            }

            networkRequestCount += 1

            do {
                let customer = try await customerService.fetchPrimaryCustomer()
                let accounts = accountProvider.accounts(for: customer)
                let transactions = accountProvider.recentTransactions(for: customer)
                state = .loaded(customer: customer, accounts: accounts, transactions: transactions)
            } catch {
                state = .failed(error.localizedDescription)
            }
        }

        loadTask = task
        await task.value
        loadTask = nil
    }
}
