//
//  MockLeagueRepository.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 02/04/2026.
//

import Foundation

final class MockLeagueRepository: LeagueRepositoryProtocol {
    var leaguesToReturn: [League]
    var errorToThrow: Error?
    var simulatedDelay: TimeInterval

    init(
        leaguesToReturn: [League] = [
            League(id: "4328", name: "English Premier League"),
            League(id: "4331", name: "Spanish La Liga"),
            League(id: "4332", name: "Italian Serie A"),
            League(id: "4335", name: "French Ligue 1")
        ],
        errorToThrow: Error? = nil,
        simulatedDelay: TimeInterval = 0
    ) {
        self.leaguesToReturn = leaguesToReturn
        self.errorToThrow = errorToThrow
        self.simulatedDelay = simulatedDelay
    }

    func fetchAllLeagues() async throws -> [League] {
        if simulatedDelay > 0 {
            try? await Task.sleep(nanoseconds: UInt64(simulatedDelay * 1_000_000_000))
        }
        if let error = errorToThrow {
            throw error
        }
        return leaguesToReturn
    }
}
