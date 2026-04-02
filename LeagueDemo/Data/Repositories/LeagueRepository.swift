//
//  LeagueRepository.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

final class LeagueRepository: LeagueRepositoryProtocol {
    private let api: APIClientProtocol

    init(api: APIClientProtocol) {
        self.api = api
    }

    func fetchAllLeagues() async throws -> [League] {
        guard let url = SportsDBEndpoint.allLeagues.url else {
            throw NetworkError.invalidURL
        }
        let response: LeaguesResponse = try await api.get(url)
        return response.leagues.map { $0.toEntity() }
    }
}
