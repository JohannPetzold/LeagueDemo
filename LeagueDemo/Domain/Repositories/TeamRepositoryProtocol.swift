//
//  TeamRepositoryProtocol.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

protocol TeamRepositoryProtocol {
    func fetchTeams(forLeagueName leagueName: String) async throws -> [Team]
}
