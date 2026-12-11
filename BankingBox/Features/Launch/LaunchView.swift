//
//  LaunchView.swift
//  BankingBox
//

import SwiftUI

struct LaunchView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    AppColors.subThemeColor,
                    AppColors.primaryYellow
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 18) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(.white.opacity(0.35))
                        .frame(width: 96, height: 96)
                        .overlay(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .strokeBorder(AppColors.textBlack.opacity(0.18), lineWidth: 1)
                        )

                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 42, weight: .semibold))
                        .foregroundStyle(AppColors.textBlack)
                }

                VStack(spacing: 6) {
                    Text("BankingBox")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(AppColors.textBlack)

                    Text("Your money, at a glance.")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(AppColors.textBlack.opacity(0.78))
                }
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("BankingBox")
        }
    }
}

#Preview {
    LaunchView()
}
