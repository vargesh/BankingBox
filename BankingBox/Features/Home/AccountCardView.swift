//
//  AccountCardView.swift
//  BankingBox
//

import SwiftUI

/// Displays a single locally mocked retail bank account card.
struct AccountCardView: View {
    let account: BankAccount

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 44, height: 44)

                Image(systemName: account.accountType.systemImage)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.accentColor)
            }

            VStack(alignment: .leading, spacing: 4) {
                VStack(alignment: .leading,spacing: 6) {
                    Text(account.accountType.rawValue)
                        .font(.headline)
                    HStack(){
                        Text(account.maskedNumber)
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text(account.formattedBalance)
                            .font(.headline.monospacedDigit())
                            .foregroundStyle(.primary)

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.tertiary)
                    }
                    
                }

                Text(account.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            
            
            
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    AccountCardView(
        account: BankAccount(
            accountType: .checking,
            maskedNumber: AccountNumberMasker.mask("12344821"),
            balance: 4850.75,
            subtitle: "Primary spending • Routing \(AccountNumberMasker.mask("43210210"))"
        )
    )
    .padding()
}
