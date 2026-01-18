//
//  AuthService.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 02/08/25.
//

import Foundation

protocol AuthServiceProtocol {
    func login(phone: String, password: String, completion: @escaping (Result<LoginResponse, NetworkError>) -> Void)
}

final class AuthService: AuthServiceProtocol {

    func login(phone: String, password: String, completion: @escaping (Result<LoginResponse, NetworkError>) -> Void) {
        guard let url = API.url(for: API.Endpoints.login) else {
            completion(.failure(.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 30

        let body = LoginRequest(phone: phone, password: password)
        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.noData))
                return
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.serverError(statusCode: httpResponse.statusCode, message: "Credenciais inválidas")))
                return
            }

            guard let data = data else {
                completion(.failure(.noData))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(LoginResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(.decodingError))
            }
        }.resume()
    }
}
