//
//  MainTabView.swift
//  BankingBox
//

import SwiftUI

enum AppTab: String, CaseIterable, Hashable {
    case home
    case payments
    case cards
    case profile
}

struct MainTabView: View {
    let session: UserSession
    let onSignOut: () -> Void
    @Binding var isDarkModeEnabled: Bool

    @State private var selectedTab: AppTab = .home
    @State private var homeViewModel: HomeViewModel

    init(
        session: UserSession,
        homeViewModel: HomeViewModel? = nil,
        isDarkModeEnabled: Binding<Bool> = .constant(false),
        onSignOut: @escaping () -> Void
    ) {
        self.session = session
        _isDarkModeEnabled = isDarkModeEnabled
        _homeViewModel = State(initialValue: homeViewModel ?? HomeViewModel())
        self.onSignOut = onSignOut
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house.fill", value: AppTab.home) {
                HomeView(viewModel: homeViewModel)
            }

            Tab("Payments", systemImage: "arrow.left.arrow.right", value: AppTab.payments) {
                ActivityView(viewModel: homeViewModel)
            }

            Tab("Cards", systemImage: "creditcard.fill", value: AppTab.cards) {
                CardsView()
            }

            Tab("Profile", systemImage: "person.crop.circle.fill", value: AppTab.profile) {
                ProfileView(
                    viewModel: homeViewModel,
                    session: session,
                    isDarkModeEnabled: $isDarkModeEnabled,
                    onSignOut: onSignOut
                )
            }
        }
        .accessibilityIdentifier("main_tab_view")
    }
}

#Preview {
    MainTabView(
        session: UserSession(username: "testuser", authenticatedAt: Date()),
        onSignOut: {}
    )
}
