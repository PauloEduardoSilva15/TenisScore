//
//  Home.swift
//  TenisScore
//
//  Created by Igor Carrasco on 23/11/26.
//

import SwiftData
import SwiftUI

struct HomeView: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.modelContext) private var context
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    
    @State private var viewModel = HomeViewModel()
    @State private var showDeleteError = false
    
    private var repository: MatchRepository {
        MatchRepository(context: context)
    }

    private func loadMatches() {
        viewModel.load(from: repository)
    }

    var body: some View {
        ScrollView {
            if viewModel.loadFailed {
                ContentUnavailableView {
                    Label("Não foi possível carregar as partidas", systemImage: "exclamationmark.triangle")
                } actions: {
                    Button("Tentar novamente", action: loadMatches)
                }
            } else if viewModel.matches.isEmpty {
                ContentUnavailableView("Nenhuma partida salva", systemImage: "tennisball")
            } else {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.matches) { match in
                        Button {
                            if !match.isFinished {
                                router.push(.matchView(match: match))
                            }
                        } label: {
                            MatchViewComponent(match: match)
                                .padding()
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                do {
                                    try withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.25)) {
                                        try viewModel.delete(match: match, from: repository)
                                    }
                                } catch {
                                    showDeleteError = true
                                }
                            } label: {
                                Label("Excluir", systemImage: "trash")
                            }
                        }
                    }
                }
            }
        }
        .swipeActionsContainer()
        .onAppear(perform: loadMatches)
        .alert("Não foi possível excluir a partida", isPresented: $showDeleteError) {
            Button("OK", role: .cancel) {}
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            AppBackgroundImg(Image(.appBackgroundImg))
        }
        .navigationTitle("Jogos anteriores")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button {
                    router.push(.newMatchView)
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .toolbarTitleDisplayMode(.inlineLarge)
    }
}

#Preview {
    NavigationView {
        HomeView()
    }
    .modelContainer(for: Match.self, inMemory: true)
    .environment(AppRouter())
}
