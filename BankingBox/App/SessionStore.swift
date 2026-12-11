//
//  SessionStore.swift
//  BankingBox
//

import Foundation
import Observation

@Observable
@MainActor
final class SessionStore {
    enum AppRoute: Equatable {
        case launching
        case unauthenticated
        case authenticated(UserSession)
    }

    private(set) var route: AppRoute = .launching

    func prepareSession() {
        guard case .launching = route else { return }
        route = .unauthenticated
    }

    func completeLogin(with session: UserSession) {
        route = .authenticated(session)
    }

    func signOut() {
        route = .unauthenticated
    }
}
