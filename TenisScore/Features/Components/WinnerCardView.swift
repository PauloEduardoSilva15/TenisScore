//
//  WinnerView.swift
//  TenisScore
//
//  Created by Paulo Eduardo Barbosa da Silva on 26/11/26.
//

import SwiftUI

struct WinnerCardView: View {
    let match: Match
//
//    var typeText: String {
//        switch result {
//        case .match:
//            return "Fim da Partida"
//        case .game(_, let number):
//            return "Fim do \(number)º Game"
//        case .set(_, let number):
//            return "Fim do \(number)º Set"
//        }
//    }

//    private var winnerName: String {
//        switch result {
//        case .game(let name, _), .set(let name, _), .match(let name):
//            return name
//        }
//    }

    var body: some View {
        VStack(spacing: 18) {
            Text("Text aqu")
                .font(.subheadline)
            HStack {
                Text("Vitória de Vencedor")
                    .bold()
                    .font(.title2)
                
                Image(systemName: "tennisball.fill")

            }

//            if !result.isMatch {
//                Divider()
//                    .padding(.trailing)
//                    .padding(.leading)
//                if let server = match.activeSet?.activeGame?.whoServes {
//                    HStack(spacing: 1) {
//                        Text("Próximo a sacar: \(server.name)")
//                            .font(.headline)
//                            .bold()
//                        Image(systemName: "figure.tennis")
//                    }
//                }
//                if let gameNumber = match.activeSet?.curGameNum,
//                   gameNumber != 1 && gameNumber % 2 == 1 {
//                    Text("Troquem o lado da quadra")
//                }
//            }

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
