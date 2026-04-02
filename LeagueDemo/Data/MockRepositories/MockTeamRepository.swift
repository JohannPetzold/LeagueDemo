//
//  MockTeamRepository.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 02/04/2026.
//

import Foundation

final class MockTeamRepository: TeamRepositoryProtocol {
    var teamsByLeagueName: [String: [Team]]
    var errorToThrow: Error?
    var simulatedDelay: TimeInterval

    init(
        teamsByLeagueName: [String: [Team]] = [
            "English Premier League": [
                Team(id: "133604", name: "Arsenal", badgeUrl: nil, logoUrl: nil),
                Team(id: "133602", name: "Chelsea", badgeUrl: nil, logoUrl: nil),
                Team(id: "133610", name: "Liverpool", badgeUrl: nil, logoUrl: nil),
                Team(id: "133613", name: "Manchester City", badgeUrl: nil, logoUrl: nil)
            ],
            "Spanish La Liga": [
                Team(id: "133739", name: "Barcelona", badgeUrl: nil, logoUrl: nil),
                Team(id: "133738", name: "Real Madrid", badgeUrl: nil, logoUrl: nil),
            ]
        ],
        errorToThrow: Error? = nil,
        simulatedDelay: TimeInterval = 0
    ) {
        self.teamsByLeagueName = teamsByLeagueName
        self.errorToThrow = errorToThrow
        self.simulatedDelay = simulatedDelay
    }

    func fetchTeams(forLeagueName leagueName: String) async throws -> [Team] {
        if simulatedDelay > 0 {
            try? await Task.sleep(nanoseconds: UInt64(simulatedDelay * 1_000_000_000))
        }
        if let error = errorToThrow {
            throw error
        }
        return teamsByLeagueName[leagueName] ?? []
    }
}
