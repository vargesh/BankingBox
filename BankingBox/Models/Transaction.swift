//
//  Transaction.swift
//  BankingBox
//

import Foundation

/// Show a mocked recent account transaction for display in the Activity tab.
struct BankTransaction: Equatable, Identifiable, Sendable {
    enum Direction: Sendable {
        case debit
        case credit
    }

    let id: UUID
    let title: String
    let category: String
    let accountLabel: String
    let dateLabel: String
    let amount: Decimal
    let direction: Direction
    let currencyCode: String

    init(
        id: UUID = UUID(),
        title: String,
        category: String,
        accountLabel: String,
        dateLabel: String,
        amount: Decimal,
        direction: Direction,
        currencyCode: String = "GBP"
    ) {
        self.id = id
        self.title = title
        self.category = category
        self.accountLabel = accountLabel
        self.dateLabel = dateLabel
        self.amount = amount
        self.direction = direction
        self.currencyCode = currencyCode
    }

    var formattedAmount: String {
        let base = amount.formatted(.currency(code: currencyCode))
        switch direction {
        case .credit:
            return "+\(base)"
        case .debit:
            return "-\(base)"
        }
    }
}
