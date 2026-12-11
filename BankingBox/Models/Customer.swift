//
//  Customer.swift
//  BankingBox
//

import Foundation

struct Customer: Codable, Equatable, Identifiable, Sendable {
    struct Company: Codable, Equatable, Sendable {
        let name: String
        let catchPhrase: String
        let bs: String
    }

    struct Address: Codable, Equatable, Sendable {
        let street: String
        let suite: String
        let city: String
        let zipcode: String

        var formattedSummary: String {
            "\(street), \(suite), \(city)"
        }
    }

    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String?
    let website: String?
    let address: Address?
    let company: Company?

    init(
        id: Int,
        name: String,
        username: String,
        email: String,
        phone: String? = nil,
        website: String? = nil,
        address: Address? = nil,
        company: Company? = nil
    ) {
        self.id = id
        self.name = name
        self.username = username
        self.email = email
        self.phone = phone
        self.website = website
        self.address = address
        self.company = company
    }

    /// Returns the customer's first name for personalized welcome content.
    var firstName: String {
        name.split(separator: " ").first.map(String.init) ?? name
    }

    /// Returns uppercase initials for profile avatars.
    var initials: String {
        let components = name.split(separator: " ")
        let letters = components.prefix(2).compactMap { $0.first }
        return String(letters).uppercased()
    }
}
