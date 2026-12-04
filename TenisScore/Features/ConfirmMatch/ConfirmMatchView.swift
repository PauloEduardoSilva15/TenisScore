//
//  MatchResumeView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 27/11/26.
//

import SwiftData
import SwiftUI

struct ConfirmMatchView: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.modelContext) private var modelContext
    @State private var showSaveError = false

    let match: Match

    var body: some View {
        VStack {
            VStack {
                TextCapsule("Partida de Tênis")
                    .padding(.top, 24)

                HStack(spacing: 16) {
                    ScoreTeamCard(match: match, side: .a, teamColor: .blue)
                        .aspectRatio(1, contentMode: .fit)
                        .padding()

                    ScoreTeamCard(match: match, side: .b, teamColor: .red)
                        .aspectRatio(1, contentMode: .fit)
                        .padding()
                }

                TextCapsule(String(match.rules.bestOf.rawValue))

                Divider()
                    .padding(.vertical, 10)

                Text("Primeiro Game")

                ServeTextCapsule(match.whoServes)
            }
            .padding()
            .glassEffect(.regular, in: .rect(cornerRadius: 30))

            Spacer()

            ConfirmButton("Iniciar primeiro Game") {
                do {
                    try MatchRepository(context: modelContext).save(match)
                } catch {
                    showSaveError = true
                    return
                }
                withAnimation {
                    router.path = [.matchView(match: match)]
                }
            }

        }
        .padding()
        .background {
            AppBackgroundImg(Image(.appBackgroundImg))
        }
        .navigationTitle("Informações da partida")
        .alert("Não foi possível salvar a partida", isPresented: $showSaveError) {
            Button("OK", role: .cancel) {}
        }
        .toolbarTitleDisplayMode(.inlineLarge)
    }
}

//#Preview {
//
//    if let match = try? Match(
//        players: [
//            Player(name: "Paulo"), Player(name: "João"), Player(name: "Vini"),
//            Player(name: "Igor"),
//        ],
//        playerQuantity: .pairs,
//        setQuantity: .three
//    ) {
//        NavigationView {
//            ConfirmMatchView(match: match)
//        }
//        .environment(AppRouter())
//    } else {
//        Text("Unable to create the preview match.")
//    }
//
//}
