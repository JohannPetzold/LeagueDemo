//
//  Team.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation

struct Team: Identifiable, Equatable, Hashable {
    let id: String
    let name: String
    let badgeUrl: String?
    let logoUrl: String?
}
