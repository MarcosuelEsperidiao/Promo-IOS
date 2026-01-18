//
//  PerfilUserViewModel.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 23/08/25.
//

import SwiftUI

final class PerfilUserViewModel: ObservableObject {
    @AppStorage(StorageKeys.userName) var userName = "usuário"
    @AppStorage(StorageKeys.profileImage) var profileImageBase64 = ""
    @AppStorage(StorageKeys.isAuthenticated) var isAuthenticated = false

    @Published var showingLogoutAlert = false
    @Published var showingTermsAlert = false

    func decodeProfileImage() -> UIImage? {
        guard !profileImageBase64.isEmpty,
              let data = Data(base64Encoded: profileImageBase64),
              let image = UIImage(data: data) else {
            return nil
        }
        return image
    }

    func performLogout() {
        profileImageBase64 = ""
        userName = ""
        isAuthenticated = false
    }
}
