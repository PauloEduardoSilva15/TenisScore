//
//  MatchScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 27/11/26.
//

import SwiftUI

struct MatchScoreView: View {
    let match: Match
    let teamColor: Color
    
    @ScaledMetric(relativeTo: .title) private var scoreSize = 66
    
    @State private var showScoringError = false
    
    //let onWin: (ScoringResult) -> Void

//    private var currentPoints: Int {
//        match.activeSet?.activeGame?.points.first {
//            $0.matchSide.id == side.id
//        }?.points ?? 0
//    }

    var body: some View {
        VStack {
            VStack {
                Spacer(minLength: 0)
                Text("\(match.teamA)")
                    .font(.callout)
                    .fontWeight(.semibold)
                Text(
                    match.score.pontoA,
                    format: .number
                )
                .font(
                    .system(
                        size: scoreSize,
                        weight: .bold,
                        design: .default
                    )
                )

                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .background(
                teamColor,
                in: .rect(cornerRadius: 30)
            )
            .glassEffect(
                .regular.tint(teamColor),
                in: .rect(cornerRadius: 30)
            )

//            HStack {
//                Spacer()
//                Button {
//                    guard !match.isEnd else { return }
//                    do {
//                        try match.decrementPoints(for: side)
//                    } catch {
//                        showScoringError = true
//                    }
//                } label: {
//                    Image(systemName: "minus")
//                        .foregroundStyle(
//                            teamColor
//                        )
//                }
//                Spacer()
//
//                Spacer()
//                Button {
//                    guard !match.isEnd else { return }
//
//                    do {
//                        if let result = try match.incrementPoints(for: side) {
//                            onWin(result)
//                        }
//                    } catch {
//                        showScoringError = true
//                    }
//                } label: {
//                    Image(systemName: "plus")
//                        .foregroundStyle(
//                            teamColor
//                        )
//                }
//                Spacer()
//            }
//            .padding(8)
//            .glassEffect(.regular, in: .capsule)
//            .disabled(match.status != .inProgress || match.isEnd)

        }
        .alert("Não foi possível atualizar o placar", isPresented: $showScoringError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("A partida não tem um game ativo disponível para alterar a pontuação.")
        }
    }
}
