//
//  AccountProvider.swift
//  BankingBox
//

import Foundation

protocol AccountProviderProtocol: Sendable {
    func accounts(for customer: Customer) -> [BankAccount]
    func recentTransactions(for customer: Customer) -> [BankTransaction]
}

/// Local mock provider
struct MockAccountProvider: AccountProviderProtocol {
    func accounts(for customer: Customer) -> [BankAccount] {
        [
            BankAccount(
                accountType: .checking,
                maskedNumber: AccountNumberMasker.mask("12344821"),
                balance: Decimal(string: "4850.75") ?? 4850.75,
                subtitle: "Everyday spending"
            ),
            BankAccount(
                accountType: .savings,
                maskedNumber: AccountNumberMasker.mask("56789034"),
                balance: Decimal(string: "18420.00") ?? 18420.00,
                subtitle: "Easy access savings"
            ),
            BankAccount(
                accountType: .reserve,
                maskedNumber: AccountNumberMasker.mask("90121156"),
                balance: Decimal(string: "1240.30") ?? 1240.30,
                subtitle: "Regular saving"
            )
        ]
    }

    func recentTransactions(for customer: Customer) -> [BankTransaction] {
        [
            BankTransaction(
                title: "Salary payment",
                category: "Income",
                accountLabel: "Everyday Checking \(AccountNumberMasker.mask("12344821"))",
                dateLabel: "Today",
                amount: Decimal(string: "2450.00") ?? 2450.00,
                direction: .credit
            ),
            BankTransaction(
                title: "Home stuff groceries",
                category: "Groceries",
                accountLabel: "Everyday Checking \(AccountNumberMasker.mask("12344821"))",
                dateLabel: "Yesterday",
                amount: Decimal(string: "84.25") ?? 84.25,
                direction: .debit
            ),
            BankTransaction(
                title: "Savings interest",
                category: "Interest",
                accountLabel: "High-Yield Savings \(AccountNumberMasker.mask("56789034"))",
                dateLabel: "2 days ago",
                amount: Decimal(string: "61.80") ?? 61.80,
                direction: .credit
            ),
            BankTransaction(
                title: "Electricity bill",
                category: "Bills & Utilities",
                accountLabel: "Everyday Checking \(AccountNumberMasker.mask("12344821"))",
                dateLabel: "4 days ago",
                amount: Decimal(string: "112.40") ?? 112.40,
                direction: .debit
            ),
            BankTransaction(
                title: "Transfer to reserve",
                category: "Transfer",
                accountLabel: "Smart Reserve \(AccountNumberMasker.mask("90121156"))",
                dateLabel: "5 days ago",
                amount: Decimal(string: "150.00") ?? 150.00,
                direction: .credit
            )
        ]
    }
}
