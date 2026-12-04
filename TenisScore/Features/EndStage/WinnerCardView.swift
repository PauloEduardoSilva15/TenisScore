//
//  WinnerView.swift
//  TenisScore
//
//  Created by Paulo Eduardo Barbosa da Silva on 26/11/26.
//

import SwiftUI

struct WinnerCardView: View {
    let match: Match
    let result: StageResult

    var typeText: String {
        switch result.stage {
        case .match:
            return "Fim da Partida"
        case .game(let number):
            return "Fim do \(number)º Game"
        case .set(let number):
            return "Fim do \(number)º Set"
        }
    }

    private var winnerName: String {
        let players = result.winner == .a ? match.teamA : match.teamB
        let name = players.filter { !$0.isEmpty }.joined(separator: " · ")
        return name.isEmpty ? result.winner.name : name
    }

    var body: some View {
        VStack(spacing: 18) {
            Text(typeText)
                .font(.subheadline)
            HStack {
                Text("Vitória de \(winnerName)")
                    .bold()
                    .font(.title2)
                
                Image(systemName: "tennisball.fill")

            }

            if result.stage != .match {
                Divider()
                    .padding(.trailing)
                    .padding(.leading)
                    HStack(spacing: 1) {
                        Text("Próximo a sacar: \(match.whoServes.name)")
                            .font(.headline)
                            .bold()
                        Image(systemName: "figure.tennis")
                    }
                if match.curGameNum != 1 && match.curGameNum % 2 == 1 {
                    Text("Troquem o lado da quadra")
                }
            }

        }
        .padding()
        .glassEffect(.regular, in: .rect(cornerRadius: 30))
        .frame(height: 200)
    }
}


//#Preview {
//    if let match = try? Match(
//        players: [Player(name: "Player 1"), Player(name: "Player 2")],
//        playerQuantity: .singles,
//        setQuantity: .three,
//        randomizePlayers: false
//    ) {
//        ZStack {
//            AppBackgroundImg(Image("AppBackgroundImg"))
//            WinnerCardView(
//                match: match,
//                result: .game(winnerName: match.teamA.name, gameNumber: 1)
//            )
//        }
//    }
//}
