//
//  RootView.swift
//  BankingBox
//

import SwiftUI

struct RootView: View {
    @State private var sessionStore = SessionStore()
    @AppStorage("isDarkModeEnabled") private var isDarkModeEnabled = false

    private let authService: any AuthServiceProtocol
    private let customerService: any CustomerServiceProtocol
    private let accountProvider: any AccountProviderProtocol

    init(
        authService: any AuthServiceProtocol = MockAuthService(),
        customerService: any CustomerServiceProtocol = RemoteCustomerService(),
        accountProvider: any AccountProviderProtocol = MockAccountProvider()
    ) {
        self.authService = authService
        self.customerService = customerService
        self.accountProvider = accountProvider
    }

    var body: some View {
        Group {
            switch sessionStore.route {
            case .launching:
                LaunchView()
                    .transition(.opacity)
                    .task {
                        withAnimation(.easeInOut(duration: 0.35)) {
                            sessionStore.prepareSession()
                        }
                    }

            case .unauthenticated:
                LoginView(
                    viewModel: LoginViewModel(authService: authService),
                    onLoginSuccess: { session in
                        withAnimation(.easeInOut(duration: 0.3)) {
                            sessionStore.completeLogin(with: session)
                        }
                    }
                )
                .transition(.opacity)

            case .authenticated(let session):
                MainTabView(
                    session: session,
                    homeViewModel: HomeViewModel(
                        customerService: customerService,
                        accountProvider: accountProvider
                    ),
                    isDarkModeEnabled: $isDarkModeEnabled,
                    onSignOut: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            sessionStore.signOut()
                        }
                    }
                )
                .transition(.opacity)
            }
        }
        .tint(AppColors.themeColor)
        .preferredColorScheme(isDarkModeEnabled ? .dark : .light)
        .animation(.easeInOut(duration: 0.3), value: sessionStore.route)
    }
}

#Preview {
    RootView()
}
