//
//  WinnerView.swift
//  TenisScore
//
//  Created by Paulo Eduardo Barbosa da Silva on 26/11/26.
//

import SwiftUI

struct WinnerCardView: View {
    let match: Match
    let type: WinnerCardType

    var typeText: String {
        switch type {
        case .match:
            return "Fim da Partida"
        case .game(let number):
            return "Fim do \(number)º Game"
        case .set(let number):
            return "Fim do \(number)º Set"
        }
    }

//    private var winnerName: String {
//        switch type {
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

            if type != .match {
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

enum WinnerCardType: Equatable {
    case game(number: Int), set(number: Int), match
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
