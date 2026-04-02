//
//  SportsDBEndpoint.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

enum SportsDBEndpoint {
    private static let base = URL(string: "https://www.thesportsdb.com/api/v1/json/123")!

    case allLeagues
    case searchAllTeams(leagueName: String)

    var url: URL? {
        switch self {
        case .allLeagues:
            return Self.base.appendingPathComponent("all_leagues.php")
        case .searchAllTeams(let leagueName):
            var components = URLComponents(url: Self.base.appendingPathComponent("search_all_teams.php"), resolvingAgainstBaseURL: false)
            components?.queryItems = [URLQueryItem(name: "l", value: leagueName)]
            return components?.url
        }
    }
}
