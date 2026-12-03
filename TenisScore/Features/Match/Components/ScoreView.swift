//
//  ScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 26/11/26.
//

import SwiftUI

struct ScoreView: View {

    let viewModel: MatchViewModel

    var body: some View {
        VStack(alignment: .center) {
            Spacer()
            Text(viewModel.winner.map { "\($0.name) venceu!" } ?? "Placar")
                .font(.title)
                .bold()
                .foregroundStyle(
                    .text
                )
            Spacer()
            HStack(spacing: 16) {
                VStack {
                    Text("Time A")
                        .foregroundStyle(Color("Team1"))
                        .font(.title2)
                        .bold()

                    Text(viewModel.match.teamA.joined(separator: " • "))
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)

                VStack {
                    Text("Time B")
                        .foregroundStyle(Color("Team2"))
                        .font(.title2)
                        .bold()

                    Text(viewModel.match.teamB.joined(separator: " • "))
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                Text("\(viewModel.match.score.setA)")
                    .foregroundStyle(Color("Team1"))
                    .frame(maxWidth: .infinity)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.vertical, 20)
                Text("\(viewModel.match.score.setB)")
                    .foregroundStyle(Color("Team2"))
                    .frame(maxWidth: .infinity)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.vertical, 20)
            }
            .overlay(alignment: .topLeading) {
                Text("Sets")
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                Text("\(viewModel.match.score.gameA)")
                    .foregroundStyle(Color("Team1"))
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                Text("\(viewModel.match.score.gameB)")
                    .foregroundStyle(Color("Team2"))
                    .frame(maxWidth: .infinity)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.vertical, 20)
            }
            .overlay(alignment: .topLeading) {
                Text("Games")
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            Spacer()
        }
        .padding()
        .glassEffect(.regular, in: .rect(cornerRadius: 26.0))
    }
}

//#Preview {
//    if let match = try? Match(
//        players: [
//            Player(name: "Paulo"), Player(name: "João"), Player(name: "Vini"),
//            Player(name: "Igor"),
//        ],
//        playerQuantity: .pairs,
//        setQuantity: .three
//    ) {
//        ScoreView(match: match)
//            .padding()
//    } else {
//        Text("Unable to create the preview match.")
//    }
//}
