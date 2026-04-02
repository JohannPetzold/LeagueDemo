//
//  LeagueResponse.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

struct LeaguesResponse: Codable {
    let leagues: [LeagueResponse]
}

struct LeagueResponse: Codable {
    let idLeague: String
    let strLeague: String
}

extension LeagueResponse {
    func toEntity() -> League {
        League(
            id: idLeague,
            name: strLeague
        )
    }
}
