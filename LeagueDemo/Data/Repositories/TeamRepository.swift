//
//  TeamRepository.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

final class TeamRepository: TeamRepositoryProtocol {
    private let api: APIClientProtocol

    init(api: APIClientProtocol) {
        self.api = api
    }

    func fetchTeams(forLeagueName leagueName: String) async throws -> [Team] {
        guard let url = SportsDBEndpoint.searchAllTeams(leagueName: leagueName).url else {
            throw NetworkError.invalidURL
        }
        let response: TeamsResponse = try await api.get(url)
        return response.teams.map { $0.toEntity() }
    }
}
