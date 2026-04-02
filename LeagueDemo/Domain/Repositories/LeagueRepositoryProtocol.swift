//
//  LeagueRepositoryProtocol.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

protocol LeagueRepositoryProtocol {
    func fetchAllLeagues() async throws -> [League]
}
