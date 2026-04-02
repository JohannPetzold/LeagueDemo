//
//  LeagueDemoApp.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import SwiftUI

@main
struct LeagueDemoApp: App {
    private let dependencies = AppDependencies.live()

    var body: some Scene {
        WindowGroup {
            LeaguesView(
                viewModel: LeaguesViewModel(
                    leaguesDependencies: dependencies.leagues
                )
            )
        }
    }
}
