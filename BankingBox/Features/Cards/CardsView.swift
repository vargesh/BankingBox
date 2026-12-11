//
//  CardsView.swift
//  BankingBox
//

import SwiftUI

/// Shows the debit, credit, and virtual cards in this demo account.
struct CardsView: View {
    private struct CardDetails: Identifiable {
        let id = UUID()
        let title: String
        let maskedNumber: String
        let subtitle: String
        let trailingAmount: String
        let systemImage: String
    }

    private let cards: [CardDetails] = [
        CardDetails(
            title: "Everyday Debit",
            maskedNumber: AccountNumberMasker.mask("12344821"),
            subtitle: "Linked to checking • Expires 09/28",
            trailingAmount: "Active",
            systemImage: "creditcard.fill"
        ),
        CardDetails(
            title: "Cashback Credit",
            maskedNumber: AccountNumberMasker.mask("23459104"),
            subtitle: "Cashback rewards • Expires 04/29",
            trailingAmount: "£1,240 balance",
            systemImage: "sparkles.rectangle.stack.fill"
        ),
        CardDetails(
            title: "Virtual Card",
            maskedNumber: AccountNumberMasker.mask("67893376"),
            subtitle: "For online shopping • Expires 12/27",
            trailingAmount: "£500 limit",
            systemImage: "lock.shield.fill"
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    cardsHeader
                    cardList
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Cards")
            .accessibilityIdentifier("cards_list_view")
        }
    }

    private var cardsHeader: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Your cards")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppColors.textBlack.opacity(0.72))

            Text("\(cards.count) cards for everyday use")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.textBlack)

            Text("Debit, credit and online cards linked to your account.")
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

    private var cardList: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Cards")
                .font(.headline)

            ForEach(cards) { card in
                cardRow(card)
            }
        }
    }

    private func cardRow(_ card: CardDetails) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 44, height: 44)

                Image(systemName: card.systemImage)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.accentColor)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(card.title)
                        .font(.headline)

                    Text(card.maskedNumber)
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                }

                Text(card.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            Text(card.trailingAmount)
                .font(.headline.monospacedDigit())
                .foregroundStyle(.primary)
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    CardsView()
}
