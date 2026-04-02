//
//  LeaguesViewModel.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation
import SwiftUI
internal import Combine
import OSLog

@MainActor
final class LeaguesViewModel: ObservableObject {

    @Published var searchText: String = ""
    @Published var selectedLeague: League?
    @Published var showCancelSearch: Bool = false

    @Published private(set) var leagues: [League] = []
    @Published private(set) var filteredSuggestions: [League] = []
    @Published private(set) var teams: [Team] = []
    @Published private(set) var transformedTeams: [Team] = []
    @Published private(set) var isLoading: Bool = false

    private let leagueRepository: LeagueRepositoryProtocol
    private let teamRepository: TeamRepositoryProtocol
    
    private let logger = Logger(subsystem: "LeagueDemo", category: "LeaguesViewModel")

    init(leaguesDependencies: LeaguesDependencies) {
        self.leagueRepository = leaguesDependencies.leagueRepository
        self.teamRepository = leaguesDependencies.teamRepository
    }
    
    enum Action {
        case onAppear
        case updateSearchText
        case clearSearch
        case showCancelSearch(Bool)
        case selectLeague(League)
    }

    @MainActor
    func handleAction(_ action: Action) {
        switch action {
        case .onAppear:
            onAppear()
        case .updateSearchText:
            filterSuggestions()
        case .clearSearch:
            clearSearch()
        case .showCancelSearch(let show):
            showCancelSearch(show: show)
        case .selectLeague(let league):
            selectLeague(league)
        }
    }

    private func errorMessage(from error: Error) -> String {
        if let netErr = error as? NetworkError { return netErr.localizedDescription }
        return "An unexpected error occurred."
    }
}

extension LeaguesViewModel {
    private func onAppear() {
        Task { @MainActor in
            isLoading = true
            defer { isLoading = false }
            do {
                let leagues = try await leagueRepository.fetchAllLeagues()
                self.leagues = leagues
                filterSuggestions()
            } catch {
                logger.error("\(self.errorMessage(from: error))")
            }
        }
    }
    
    private func filterSuggestions() {
        let text = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty {
            filteredSuggestions = leagues
        } else {
            filteredSuggestions = leagues.filter { $0.name.localizedCaseInsensitiveContains(text) }
        }
    }
    
    private func clearSearch() {
        searchText = ""
        selectedLeague = nil
    }
    
    private func showCancelSearch(show: Bool) {
        withAnimation(.easeOut(duration: 0.2)) {
            showCancelSearch = show
        }
    }
    
    private func selectLeague(_ league: League) {
        transformedTeams = []
        selectedLeague = league
        searchText = league.name
        Task { @MainActor in
            isLoading = true
            defer { isLoading = false }
            do {
                let teams = try await teamRepository.fetchTeams(forLeagueName: league.name)
                self.teams = teams
                self.transformedTeams = self.sortedTeams(teams)
            } catch {
                logger.error("\(self.errorMessage(from: error))")
            }
        }
    }
    
    private func sortedTeams(_ teams: [Team]) -> [Team] {
        let sorted = teams.sorted { $0.name > $1.name }
        return sorted.enumerated().compactMap { index, team in
            index.isMultiple(of: 2) ? team : nil
        }
    }
}
