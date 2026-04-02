//
//  APIClientProtocol.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

protocol APIClientProtocol {
    func get<T: Decodable>(_ url: URL) async throws -> T
}

enum NetworkError: Error, LocalizedError, Equatable {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(statusCode: Int)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "networkerror_invalidurl".localized()
        case .invalidResponse:
            return "networkerror_invalidresponse".localized()
        case .decodingError:
            return "networkerror_decodingerror".localized()
        case .serverError(let status):
            return "networkerror_servererror".localized(status)
        }
    }
}
