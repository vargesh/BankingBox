//
//  BankAccount.swift
//  BankingBox
//

import Foundation

enum AccountNumberMasker {
    static func mask(_ accountNumber: String) -> String {
        let digits = accountNumber.filter(\.isNumber)
        let visibleDigits = String(digits.suffix(4))
        return "•••• \(visibleDigits)"
    }
}

/// Represents a locally mocked retail banking account for the signed-in customer.
struct BankAccount: Equatable, Hashable, Identifiable, Sendable {
    enum AccountType: String, CaseIterable, Hashable, Sendable {
        case checking = "Everyday Checking"
        case savings = "High-Yield Savings"
        case reserve = "Smart Reserve"

        var systemImage: String {
            switch self {
            case .checking:
                return "creditcard.fill"
            case .savings:
                return "banknote.fill"
            case .reserve:
                return "shield.lefthalf.filled"
            }
        }
    }

    let id: UUID
    let accountType: AccountType
    let maskedNumber: String
    let balance: Decimal
    let currencyCode: String
    let subtitle: String

    init(
        id: UUID = UUID(),
        accountType: AccountType,
        maskedNumber: String,
        balance: Decimal,
        currencyCode: String = "GBP",
        subtitle: String
    ) {
        self.id = id
        self.accountType = accountType
        self.maskedNumber = maskedNumber
        self.balance = balance
        self.currencyCode = currencyCode
        self.subtitle = subtitle
    }

    var formattedBalance: String {
        balance.formatted(.currency(code: currencyCode))
    }
}
