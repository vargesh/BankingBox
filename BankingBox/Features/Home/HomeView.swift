//
//  HomeView.swift
//  BankingBox
//

import SwiftUI

/// Displays the signed-in customer's welcome summary and locally mocked retail accounts.
struct HomeView: View {
    let viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    loadingView
                case .loaded(let customer, let accounts, _):
                    accountContent(customer: customer, accounts: accounts)
                case .failed(let message):
                    errorView(message: message)
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: BankAccount.self) { account in
                AccountDetailView(
                    account: account,
                    transactions: transactions(for: account)
                )
            }
            .task {
                await viewModel.loadIfNeeded()
            }
        }
    }

    private var loadingView: some View {
        VStack(spacing: 14) {
            ProgressView()
                .controlSize(.large)

            Text("Loading your account summary...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }

    private func errorView(message: String) -> some View {
        ContentUnavailableView {
            Label("Unable to Load Accounts", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                Task {
                    await viewModel.refresh()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }

    private func accountContent(customer: Customer, accounts: [BankAccount]) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                welcomeCard(customer: customer)
                balanceCard
                accountsSection(accounts: accounts)
            }
            .padding(20)
        }
        .background(Color(.systemGroupedBackground))
        .refreshable {
            await viewModel.refresh()
        }
    }

    private func welcomeCard(customer: Customer) -> some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.15))
                    .frame(width: 52, height: 52)

                Text(customer.initials)
                    .font(.headline.bold())
                    .foregroundStyle(Color.accentColor)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("Welcome back, \(customer.firstName)")
                    .font(.title3.bold())

                Text(customer.name)
                    .font(.subheadline.weight(.medium))

                Text("@\(customer.username) • \(customer.email)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }

            Spacer()
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var balanceCard: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Total Balance")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppColors.textBlack.opacity(0.72))

            Text(viewModel.totalBalance.formatted(.currency(code: "GBP")))
                .font(.system(size: 32, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(AppColors.textBlack)

            Text("Across your \(viewModel.accounts.count) accounts")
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

    private func accountsSection(accounts: [BankAccount]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Accounts")
                .font(.headline)

            ForEach(accounts) { account in
                NavigationLink(value: account) {
                    AccountCardView(account: account)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func transactions(for account: BankAccount) -> [BankTransaction] {
        viewModel.transactions.filter {
            $0.accountLabel.contains(account.maskedNumber)
        }
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel())
}
