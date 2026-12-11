//
//  ProfileView.swift
//  BankingBox
//

import SwiftUI

/// Displays customer profile details from the shared loaded state and allows signing out.
struct ProfileView: View {
    let viewModel: HomeViewModel
    let session: UserSession
    @Binding var isDarkModeEnabled: Bool
    let onSignOut: () -> Void

    var body: some View {
        NavigationStack {
            List {
                if let customer = viewModel.customer {
                    Section("Customer Profile") {
                        LabeledContent("Full Name", value: customer.name)
                        LabeledContent("Username", value: "@\(customer.username)")
                        LabeledContent("Email", value: customer.email)

                        if let phone = customer.phone {
                            LabeledContent("Phone", value: phone)
                        }
                        if let address = customer.address {
                            LabeledContent("Address", value: address.formattedSummary)
                        }
                        if let company = customer.company {
                            LabeledContent("Employer", value: company.name)
                        }
                    }
                } else {
                    Section("Customer Profile") {
                        Text("Your profile details will show here when they’re available.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Appearance") {
                    Toggle("Dark Mode", isOn: $isDarkModeEnabled)
                        .accessibilityIdentifier("profile_dark_mode_toggle")
                }

                Section("Session & Security") {
                    LabeledContent("Signed In As", value: session.username)
                    LabeledContent(
                        "Authenticated",
                        value: session.authenticatedAt.formatted(date: .omitted, time: .shortened)
                    )
                    Text("This demo keeps you signed in only while the app is open. Your password isn’t saved.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section {
                    Button(role: .destructive, action: onSignOut) {
                        HStack {
                            Spacer()
                            Text("Sign Out")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .accessibilityIdentifier("profile_sign_out_button")
                }
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView(
        viewModel: HomeViewModel(),
        session: UserSession(username: "testuser", authenticatedAt: Date()),
        isDarkModeEnabled: .constant(false),
        onSignOut: {}
    )
}
