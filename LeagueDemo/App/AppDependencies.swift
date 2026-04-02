//
//  AppDependencies.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

struct AppDependencies {
    let apiClient: APIClientProtocol
    let leagues: LeaguesDependencies

    static func live() -> Self {
        let api = APIClient()
        return Self(apiClient: api, leagues: .live(api: api))
    }

    static func mock() -> Self {
        Self(apiClient: APIClient(), leagues: .mock())
    }
}

struct LeaguesDependencies {
    let leagueRepository: LeagueRepositoryProtocol
    let teamRepository: TeamRepositoryProtocol

    static func live(api: APIClientProtocol = APIClient()) -> Self {
        Self(
            leagueRepository: LeagueRepository(api: api),
            teamRepository: TeamRepository(api: api)
        )
    }

    static func mock() -> Self {
        Self(
            leagueRepository: MockLeagueRepository(),
            teamRepository: MockTeamRepository()
        )
    }
}
