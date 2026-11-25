//
//  Home.swift
//  TenisScore
//
//  Created by Igor Carrasco on 23/11/26.
//

import SwiftUI
import SwiftData

/// Tela temporária para validar a pontuação manualmente.
struct MatchTestView: View {
    /// Partida em teste.
    let match: Match

    var body: some View {
        VStack(spacing: 24) {
            SideRow(match: match, side: .a, names: match.playersA)
            SideRow(match: match, side: .b, names: match.playersB)

            Button("Desfazer") {
                match.undo()
            }
        }
        .padding()
    }
}

/// Linha com o placar de um lado.
private struct SideRow: View {
    let match: Match
    let side: Side
    let names: [String]

    private var title: String {
        names.joined(separator: " / ")
    }

    private var games: Int {
        match.score.gamesWon.filter { $0 == side }.count
    }

    private var points: String {
        match.score.game.label(for: side)
    }

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Text("Games: \(games)")
            Text(points)
                .font(.title)
            Button("+1") {
                match.addPoint(to: side)
            }
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    MatchTestView(match: Match(playersA: ["Ana"], playersB: ["Bia"]))
        .modelContainer(for: Match.self, inMemory: true)
}
