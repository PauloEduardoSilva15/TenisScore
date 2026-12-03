////
////  Home.swift
////  TenisScore
////
////  Created by Igor Carrasco on 23/11/26.
////
//
//import SwiftData
//import SwiftUI
//
//struct HomeView: View {
////    @Environment(AppRouter.self) private var router
//
////    @Query private var matches: [Match]
////    @Environment(\.modelContext) private var modelContext
//
//    var body: some View {
//        ScrollView {
//            ForEach(matches) { match in
//                Button {
//                    if (!match.isEnd) {
//                        router.push(.matchView(match: match))
//                    }
//                } label: {
//                    MatchViewComponent(match: match)
//                        .padding(.horizontal)
//                        .padding(.vertical, 8)
//                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
//                            Button(role: .destructive) {
//                                modelContext.delete(match)
//                            } label: {
//                                Label("Excluir", systemImage: "trash")
//                            }
//                        }
//                }
//            }
//        }
//        .swipeActionsContainer()
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background {
//            AppBackgroundImg(Image(.appBackgroundImg))
//        }
//        .navigationTitle("Jogos anteriores")
//        .toolbar {
//            ToolbarItem(placement: .confirmationAction) {
//                Button {
//                    router.push(.newMatchView)
//                } label: {
//                    Image(systemName: "plus")
//                }
//            }
//        }
//        .toolbarTitleDisplayMode(.inlineLarge)
//    }
//}
//
///// MockUp de preview
//private func makePreviewContainer() throws -> ModelContainer {
//    let schema = Schema([
//        Match.self,
//        MatchSet.self,
//        Game.self,
//        GameSidePoints.self,
//        MatchSide.self,
//        Player.self
//    ])
//    let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
//    
//    let container = try ModelContainer(for: schema, configurations: [config])
//    let context = container.mainContext
//
//    let pairsPlayers = [
//        Player(name: "Vini"),
//        Player(name: "Igor"),
//        Player(name: "Paulo"),
//        Player(name: "Duque")
//    ]
//    let completedMatch = try Match(
//        players: pairsPlayers,
//        playerQuantity: .pairs,
//        setQuantity: .five,
//        tieBreaker: true,
//        randomizePlayers: false,
//        teamNames: ["Time 1", "Time 2"]
//    )
//    completedMatch.status = .completed
//    context.insert(completedMatch)
//
//    let singlesPlayers = [
//        Player(name: "Lucas"),
//        Player(name: "Rafael")
//    ]
//    let activeMatch = try Match(
//        players: singlesPlayers,
//        playerQuantity: .singles,
//        setQuantity: .three,
//        tieBreaker: true,
//        randomizePlayers: false,
//        teamNames: ["Jogador A", "Jogador B"]
//    )
//    context.insert(activeMatch)
//
//    try context.save()
//    return container
//}
//
//#Preview {
//    let container = try! makePreviewContainer()
//
//    NavigationStack {
//        HomeView()
//    }
//    .environment(AppRouter())
//    .modelContainer(container)
//}
//
////#Preview {
////    NavigationView {
////        HomeView()
////    }
////    .environment(AppRouter())
////}
