//
//  LoginViewModel.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 02/08/25.
//

import Foundation
import SwiftUI

final class LoginViewModel: ObservableObject {
    @Published var phone = ""
    @Published var password = ""
    @Published var errorMessage: String?
    @Published var isLoading = false

    @AppStorage(StorageKeys.isAuthenticated) var isAuthenticated = false
    @AppStorage(StorageKeys.userName) var userName = ""

    private let authService: AuthServiceProtocol

    init(authService: AuthServiceProtocol = AuthService()) {
        self.authService = authService
    }

    func login() {
        guard validateInputs() else { return }

        isLoading = true
        errorMessage = nil

        authService.login(phone: phone, password: password) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false

                switch result {
                case .success(let response):
                    self?.userName = response.name
                    self?.isAuthenticated = true
                case .failure(let error):
                    self?.errorMessage = error.errorDescription
                }
            }
        }
    }

    func logout() {
        isAuthenticated = false
        userName = ""
        UserDefaults.standard.removeObject(forKey: StorageKeys.profileImage)
    }

    private func validateInputs() -> Bool {
        guard !phone.isEmpty, !password.isEmpty else {
            errorMessage = "Por favor, preencha todos os campos"
            return false
        }

        guard phone.count >= Validation.phoneMinLength else {
            errorMessage = "O número de telefone deve ter no mínimo 11 dígitos"
            return false
        }

        guard password.count == Validation.passwordLength else {
            errorMessage = "A senha deve ter \(Validation.passwordLength) dígitos"
            return false
        }

        return true
    }
}
