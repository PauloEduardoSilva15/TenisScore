//
//  ScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 26/11/26.
//

import SwiftUI

struct ScoreView: View {

    @State var match: Match

    var body: some View {
        VStack(alignment: .center) {
            Spacer()
            Text("Placar")
                .font(.title)
                .bold()
                .foregroundStyle(
                    .text
                )
            Spacer()
            HStack(spacing: 16) {
                VStack {
                    Text(match.teamA.name)
                        .foregroundStyle(Color("Team1"))
                        .font(.title2)
                        .bold()

                    Text(
                        match.teamA.players.map(\.name).joined(
                            separator: " · "
                        )
                    )
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)

                VStack {
                    Text(match.teamB.name)
                        .foregroundStyle(Color("Team2"))
                        .font(.title2)
                        .bold()

                    Text(
                        match.teamB.players.map(\.name).joined(
                            separator: " · "
                        )
                    )
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                Text(match.setsWon(by: match.teamA), format: .number)
                    .foregroundStyle(Color("Team1"))
                    .frame(maxWidth: .infinity)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.vertical, 20)
                Text(match.setsWon(by: match.teamB), format: .number)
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
                Text(match.activeSet?.teamAGamesWon ?? 0, format: .number)
                    .foregroundStyle(Color("Team1"))
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                Text(match.activeSet?.teamBGamesWon ?? 0, format: .number)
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

#Preview {
    if let match = try? Match(
        players: [
            Player(name: "Paulo"), Player(name: "João"), Player(name: "Vini"),
            Player(name: "Igor"),
        ],
        playerQuantity: .pairs,
        setQuantity: .three
    ) {
        ScoreView(match: match)
            .padding()
    } else {
        Text("Unable to create the preview match.")
    }
}
