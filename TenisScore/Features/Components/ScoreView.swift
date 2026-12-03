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
                    Text("Nome")
                        .foregroundStyle(Color("Team1"))
                        .font(.title2)
                        .bold()

                    Text("Nome dos jogadores")
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)

                VStack {
                    Text("Time B")
                        .foregroundStyle(Color("Team2"))
                        .font(.title2)
                        .bold()

                    Text("Nome jogadores B")
//                    .padding(1)
                }
                .frame(maxWidth: .infinity)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                Text("0")
                    .foregroundStyle(Color("Team1"))
                    .frame(maxWidth: .infinity)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding(.vertical, 20)
                Text("1")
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
                Text("4")
                    .foregroundStyle(Color("Team1"))
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                Text("1")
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
