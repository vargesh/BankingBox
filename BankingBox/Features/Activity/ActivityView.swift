//
//  ActivityView.swift
//  BankingBox
//

import SwiftUI

/// Displays locally mocked recent transactions without call repeat network calls.
struct ActivityView: View {
    let viewModel: HomeViewModel

    @State private var selectedFilter: FilterOption = .all

    private enum FilterOption: String, CaseIterable, Identifiable {
        case all = "All"
        case credits = "Deposits"
        case debits = "Spending"

        var id: String { rawValue }
    }

    private var filteredTransactions: [BankTransaction] {
        switch selectedFilter {
        case .all:
            return viewModel.transactions
        case .credits:
            return viewModel.transactions.filter { $0.direction == .credit }
        case .debits:
            return viewModel.transactions.filter { $0.direction == .debit }
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    VStack(spacing: 12) {
                        ProgressView()
                        Text("Loading recent activity...")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemGroupedBackground))
                case .failed(let message):
                    ContentUnavailableView {
                        Label("Activity Unavailable", systemImage: "exclamationmark.circle")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Retry") {
                            Task {
                                await viewModel.refresh()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                case .loaded:
                    List {
                        Section {
                            Picker("Filter", selection: $selectedFilter) {
                                ForEach(FilterOption.allCases) { option in
                                    Text(option.rawValue).tag(option)
                                }
                            }
                            .pickerStyle(.segmented)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                        }

                        Section("Recent Transactions") {
                            ForEach(filteredTransactions) { transaction in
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

                                        Text("\(transaction.accountLabel) • \(transaction.dateLabel)")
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
                                .padding(.vertical, 4)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Activity")
        }
    }
}

#Preview {
    ActivityView(viewModel: HomeViewModel())
}
