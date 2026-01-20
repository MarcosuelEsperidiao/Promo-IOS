//
//  Constants.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 18/01/26.
//

import SwiftUI

// MARK: - API Configuration

enum API {
    static let baseURL = "https://144.22.225.3:5000"

    enum Endpoints {
        static let login = "/login"
        static let users = "/users"
        static let products = "/products"
    }

    static func url(for endpoint: String) -> URL? {
        URL(string: baseURL + endpoint)
    }
}

// MARK: - App Colors

extension Color {
    static let appPrimary = Color(hex: "#257E45")
    static let appBackground = Color(hex: "#DADADA")
    static let appSecondary = Color(hex: "#1A5C32")
}

// MARK: - Layout Constants

enum Layout {
    static let defaultPadding: CGFloat = 20
    static let smallPadding: CGFloat = 12
    static let cornerRadius: CGFloat = 10
    static let buttonHeight: CGFloat = 48
    static let profileImageSize: CGFloat = 60
}

// MARK: - Validation Constants

enum Validation {
    static let phoneMinLength = 16
    static let passwordLength = 6
}

// MARK: - Storage Keys

enum StorageKeys {
    static let isAuthenticated = "isAuthenticated"
    static let userName = "userName"
    static let profileImage = "profileImage"
}
