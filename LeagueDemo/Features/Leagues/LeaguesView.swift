//
//  LeaguesView.swift
//  LeagueDemo
//
//  Created by Johann Petzold on 01/04/2026.
//

import Foundation
import SwiftUI

struct LeaguesView: View {
    @StateObject private var viewModel: LeaguesViewModel

    init(viewModel: LeaguesViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    @FocusState private var focusedField: Focus?
    @State private var searchBarHeight: CGFloat = 0
    @State private var itemWidth: CGFloat = 0
    
    enum Focus: Int, Hashable {
        case search
    }

    private let gridColumns: [GridItem] = [
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6)
    ]

    var body: some View {
        ZStack {
            Group {
                if viewModel.selectedLeague != nil && viewModel.searchText == viewModel.selectedLeague?.name {
                    teamsGrid
                } else if !viewModel.searchText.isEmpty {
                    suggestionsList
                }
            }
            .animation(.default, value: viewModel.selectedLeague)
            
            searchBar
                .frame(maxHeight: .infinity, alignment: .top)
        }
        .overlay(alignment: .center) {
            if viewModel.isLoading {
                ProgressView()
            }
        }
        .task { viewModel.handleAction(.onAppear) }
        .onChange(of: focusedField) { oldValue, newValue in
            viewModel.handleAction(.showCancelSearch(newValue != nil))
        }
        .onChange(of: viewModel.searchText) { oldValue, newValue in
            viewModel.handleAction(.updateSearchText)
        }
        .onChange(of: viewModel.selectedLeague) { oldValue, newValue in
            if newValue != nil {
                focusedField = nil
            }
        }
    }
    
    private var searchBar: some View {
        HStack(spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("leaguesview_search_placeholder".localized(), text: $viewModel.searchText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($focusedField, equals: .search)
                    .submitLabel(.return)
                if !viewModel.searchText.isEmpty {
                    Button {
                        viewModel.handleAction(.clearSearch)
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(12)
            .background(.white, in: RoundedRectangle(cornerRadius: 12))
            if viewModel.showCancelSearch {
                Button {
                    focusedField = nil
                } label: {
                    Text("leaguesview_search_cancel".localized())
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 12)
        .background(.ultraThinMaterial)
        .heightRecorder { height in
            searchBarHeight = height
        }
    }

    private var suggestionsList: some View {
        List(viewModel.filteredSuggestions) { league in
            Button {
                viewModel.handleAction(.selectLeague(league))
            } label: {
                Text(league.name)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

        }
        .listStyle(.plain)
        .padding(.top, searchBarHeight)
    }

    private var teamsGrid: some View {
        ScrollView {
            LazyVGrid(columns: gridColumns, spacing: 12) {
                ForEach(viewModel.transformedTeams) { team in
                    Group {
                        if let urlString = team.badgeUrl ?? team.logoUrl {
                            AsyncImage(url: URL(string: urlString)) { phase in
                                switch phase {
                                case .empty:
                                    Color.gray.opacity(0.1)
                                        .overlay {
                                            ProgressView()
                                        }
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                case .failure:
                                    failureImage
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        } else {
                            failureImage
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: itemWidth)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(8)
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, searchBarHeight + 12)
        }
        .widthRecorder { width in
            itemWidth = (width - 36) / 2
        }
    }
    
    private var failureImage: some View {
        Color.gray.opacity(0.15)
            .overlay {
                Image(systemName: "photo.badge.exclamationmark")
                    .resizable()
                    .scaledToFit()
                    .frame(width: itemWidth / 4, height: itemWidth / 4)
                    .foregroundStyle(.secondary)
            }
    }
}

extension View {
    @ViewBuilder fileprivate func widthRecorder(update: @escaping (_ value: CGFloat) -> Void) -> some View {
        self
            .background(
                GeometryReader { proxy in
                    Color.clear.preference(key: CGFloatPreferenceKey.self, value: proxy.size.width)
                }
            )
            .onPreferenceChange(CGFloatPreferenceKey.self, perform: update)
    }
    
    @ViewBuilder fileprivate func heightRecorder(update: @escaping (_ value: CGFloat) -> Void) -> some View {
        self
            .background(
                GeometryReader { proxy in
                    Color.clear.preference(key: CGFloatPreferenceKey.self, value: proxy.size.height)
                }
            )
            .onPreferenceChange(CGFloatPreferenceKey.self, perform: update)
    }
}

fileprivate struct CGFloatPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
    }
}

#Preview {
    let vm = LeaguesViewModel(leaguesDependencies: LeaguesDependencies.mock())
    LeaguesView(viewModel: vm)
}
