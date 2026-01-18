//
//  CreateUserViewModel.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 22/08/25.
//

import SwiftUI

final class CreateUserViewModel: ObservableObject {
    @Published var name = ""
    @Published var phone = ""
    @Published var password = ""
    @Published var message: String?
    @Published var isLoading = false
    @Published var success = false

    private let service: CreateUserServiceProtocol

    init(service: CreateUserServiceProtocol = CreateUserService()) {
        self.service = service
    }

    func formatPhoneNumber(_ number: String) -> String {
        number.formatPhoneNumber()
    }

    func createUser() {
        guard validateInputs() else { return }

        isLoading = true
        message = nil

        let user = CreateUser(name: name, phone: phone, password: password)

        service.createUser(user) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false

                switch result {
                case .success:
                    self?.success = true
                    self?.message = "Conta criada com sucesso"
                case .failure(let error):
                    self?.message = error.errorDescription
                }
            }
        }
    }

    private func validateInputs() -> Bool {
        guard !name.isEmpty, !phone.isEmpty, !password.isEmpty else {
            message = "Por favor, preencha todos os campos"
            return false
        }

        guard phone.count >= Validation.phoneMinLength else {
            message = "O número de telefone deve ter no mínimo 11 dígitos"
            return false
        }

        guard password.count == Validation.passwordLength else {
            message = "A senha deve ter \(Validation.passwordLength) dígitos"
            return false
        }

        return true
    }
}
