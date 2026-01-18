//
//  AddProductViewModel.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 22/08/25.
//

import SwiftUI
import UIKit

@MainActor
final class AddProductViewModel: ObservableObject {
    @Published var location = ""
    @Published var address = ""
    @Published var price = ""
    @Published var description = ""
    @Published var image: UIImage?
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var alertMessage = ""

    private let service: AddProductServiceProtocol

    init(service: AddProductServiceProtocol = AddProductService()) {
        self.service = service
    }

    var canSend: Bool {
        !location.isEmpty && !address.isEmpty && !price.isEmpty && image != nil
    }

    func sendProduct() {
        guard let priceValue = Double(price), let image = image else {
            alertMessage = "Preencha todos os campos corretamente."
            showAlert = true
            return
        }

        guard let imageBase64 = image.jpegData(compressionQuality: 0.2)?.base64EncodedString() else {
            alertMessage = "Erro ao processar imagem."
            showAlert = true
            return
        }

        guard let userName = UserDefaults.standard.string(forKey: StorageKeys.userName) else {
            alertMessage = "Usuário não encontrado."
            showAlert = true
            return
        }

        isLoading = true
        let profileImage = UserDefaults.standard.string(forKey: StorageKeys.profileImage)
        let timestamp = ISO8601DateFormatter().string(from: Date())

        let product = Product(
            location: location,
            locario: address,
            price: priceValue,
            image: imageBase64,
            userName: userName,
            profileImage: profileImage,
            description: description,
            timestamp: timestamp
        )

        service.addProduct(product) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false

                switch result {
                case .success:
                    self?.alertMessage = "Produto enviado com sucesso!"
                    self?.clearForm()
                case .failure(let error):
                    self?.alertMessage = error.errorDescription ?? "Erro ao enviar produto"
                }
                self?.showAlert = true
            }
        }
    }

    private func clearForm() {
        location = ""
        address = ""
        price = ""
        description = ""
        image = nil
    }
}
