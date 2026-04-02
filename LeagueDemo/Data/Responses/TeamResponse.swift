//
//  TeamResponse.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

struct TeamsResponse: Codable {
    let teams: [TeamResponse]
}

struct TeamResponse: Codable {
    let idTeam: String
    let strTeam: String
    let strBadge: String?
    let strLogo: String?
}

extension TeamResponse {
    func toEntity() -> Team {
        Team(
            id: idTeam,
            name: strTeam,
            badgeUrl: strBadge,
            logoUrl: strLogo
        )
    }
}
