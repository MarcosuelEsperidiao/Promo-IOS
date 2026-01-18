//
//  LayoutUserViewModel.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 12/08/25.
//

import Foundation
import SwiftUI

final class LayoutUserViewModel: ObservableObject {
    @Published var user = User(name: "usuário", profileImageBase64: nil)
    @Published var products: [Product] = []
    @Published var isRefreshing = false
    @Published var errorMessage: String?

    init() {
        loadUser()
        loadProfileImage()
        fetchProducts()
    }

    func loadUser() {
        if let savedName = UserDefaults.standard.string(forKey: StorageKeys.userName) {
            user.name = savedName
        }
    }

    func saveUserName(_ name: String) {
        user.name = name
        UserDefaults.standard.set(name, forKey: StorageKeys.userName)
    }

    func saveProfileImage(_ image: UIImage) {
        if let data = image.pngData() {
            let base64String = data.base64EncodedString()
            user.profileImageBase64 = base64String
            UserDefaults.standard.set(base64String, forKey: StorageKeys.profileImage)
        }
    }

    func loadProfileImage() {
        if let base64String = UserDefaults.standard.string(forKey: StorageKeys.profileImage) {
            user.profileImageBase64 = base64String
        }
    }

    func fetchProducts() {
        guard let url = API.url(for: API.Endpoints.products) else {
            errorMessage = "URL inválida"
            return
        }

        isRefreshing = true
        errorMessage = nil

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            DispatchQueue.main.async {
                self?.isRefreshing = false

                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    return
                }

                guard let data = data else {
                    self?.errorMessage = "Nenhum dado recebido"
                    return
                }

                do {
                    let products = try JSONDecoder().decode([Product].self, from: data)
                    self?.products = products
                } catch {
                    self?.errorMessage = "Erro ao processar dados"
                }
            }
        }.resume()
    }
}

