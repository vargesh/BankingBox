//
//  AccountDetailView.swift
//  BankingBox
//

import SwiftUI

/// Displays detailed balance, account metadata, and recent transactions for a selected bank account.
struct AccountDetailView: View {
    let account: BankAccount
    let transactions: [BankTransaction]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                balanceBanner
                accountDetailsCard
                recentTransactionsSection
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(account.accountType.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("account_detail_view")
    }

    private var balanceBanner: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: account.accountType.systemImage)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColors.textBlack.opacity(0.72))

                Text(account.maskedNumber)
                    .font(.subheadline.weight(.semibold).monospacedDigit())
                    .foregroundStyle(AppColors.textBlack.opacity(0.72))
            }

            Text(account.formattedBalance)
                .font(.system(size: 32, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(AppColors.textBlack)

            Text("Available Balance • \(account.currencyCode)")
                .font(.caption)
                .foregroundStyle(AppColors.textBlack.opacity(0.68))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            LinearGradient(
                colors: [
                    AppColors.subThemeColor,
                    AppColors.primaryYellow
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var accountDetailsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Account Details")
                .font(.headline)

            VStack(spacing: 0) {
                detailRow(label: "Account Type", value: account.accountType.rawValue)
                Divider().padding(.leading, 16)
                detailRow(label: "Account Number", value: account.maskedNumber)
                Divider().padding(.leading, 16)
                detailRow(label: "Status", value: "Active")
                Divider().padding(.leading, 16)
                detailRow(label: "Highlights", value: account.subtitle)
            }
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private func detailRow(label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer(minLength: 12)

            Text(value)
                .font(.subheadline.weight(.medium))
                .multilineTextAlignment(.trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var recentTransactionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Activity")
                .font(.headline)

            if transactions.isEmpty {
                Text("No recent transactions for this account.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            } else {
                VStack(spacing: 0) {
                    ForEach(Array(transactions.enumerated()), id: \.element.id) { index, transaction in
                        transactionRow(transaction)

                        if index < transactions.count - 1 {
                            Divider().padding(.leading, 56)
                        }
                    }
                }
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }

    private func transactionRow(_ transaction: BankTransaction) -> some View {
        HStack(spacing: 12) {
            Image(
                systemName: transaction.direction == .credit
                    ? "arrow.down.left.circle.fill"
                    : "arrow.up.right.circle.fill"
            )
            .font(.title3)
            .foregroundStyle(
                transaction.direction == .credit ? Color.green : Color.secondary
            )

            VStack(alignment: .leading, spacing: 3) {
                Text(transaction.title)
                    .font(.subheadline.weight(.semibold))

                Text("\(transaction.category) • \(transaction.dateLabel)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            Text(transaction.formattedAmount)
                .font(.subheadline.weight(.semibold).monospacedDigit())
                .foregroundStyle(
                    transaction.direction == .credit ? Color.green : Color.primary
                )
        }
        .padding(16)
    }
}

#Preview {
    NavigationStack {
        AccountDetailView(
            account: BankAccount(
                accountType: .checking,
                maskedNumber: AccountNumberMasker.mask("12344821"),
                balance: 4850.75,
                subtitle: "Primary spending • Routing \(AccountNumberMasker.mask("43210210"))"
            ),
            transactions: [
                BankTransaction(
                    title: "Direct Deposit — Payroll",
                    category: "Income",
                    accountLabel: "Everyday Checking \(AccountNumberMasker.mask("12344821"))",
                    dateLabel: "Today",
                    amount: 2450.00,
                    direction: .credit
                ),
                BankTransaction(
                    title: "Whole Foods Market",
                    category: "Groceries",
                    accountLabel: "Everyday Checking \(AccountNumberMasker.mask("12344821"))",
                    dateLabel: "Yesterday",
                    amount: 84.25,
                    direction: .debit
                )
            ]
        )
    }
}
