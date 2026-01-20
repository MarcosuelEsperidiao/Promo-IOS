//
//  NetworkError.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 18/01/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(statusCode: Int, message: String?)
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL inválida"
        case .noData:
            return "Nenhum dado recebido do servidor"
        case .decodingError:
            return "Erro ao processar resposta do servidor"
        case .serverError(let statusCode, let message):
            return message ?? "Erro do servidor: \(statusCode)"
        case .networkError(let error):
            return error.localizedDescription
        }
    }
}
