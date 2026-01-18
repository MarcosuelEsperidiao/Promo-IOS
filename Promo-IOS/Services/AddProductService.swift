//
//  AddProductService.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 22/08/25.
//

import Foundation

protocol AddProductServiceProtocol {
    func addProduct(_ product: Product, completion: @escaping (Result<Void, NetworkError>) -> Void)
}

final class AddProductService: AddProductServiceProtocol {

    func addProduct(_ product: Product, completion: @escaping (Result<Void, NetworkError>) -> Void) {
        guard let url = API.url(for: API.Endpoints.products) else {
            completion(.failure(.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 60

        do {
            request.httpBody = try JSONEncoder().encode(product)
        } catch {
            completion(.failure(.networkError(error)))
            return
        }

        URLSession.shared.dataTask(with: request) { _, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.noData))
                return
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.serverError(statusCode: httpResponse.statusCode, message: "Erro ao enviar produto")))
                return
            }

            completion(.success(()))
        }.resume()
    }
}
