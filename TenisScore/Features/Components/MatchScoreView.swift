//
//  MatchScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 27/11/26.
//

import SwiftUI

struct MatchScoreView: View {
    let side: MatchSide
    let match: Match
    let teamColor: Color
    
    @ScaledMetric(relativeTo: .title) private var scoreSize = 66
    
    @State private var showScoringError = false
    
    let matchWin: () -> Void
    let setWin: () -> Void
    let gameWin: () -> Void

    private var currentPoints: Int {
        match.activeSet?.activeGame?.points.first {
            $0.matchSide.id == side.id
        }?.points ?? 0
    }

    var body: some View {
        VStack {
            VStack {
                Spacer(minLength: 0)
                Text(side.name)
                    .font(.callout)
                    .fontWeight(.semibold)
                Text(
                    currentPoints,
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

            HStack {
                Spacer()
                Button {
                    guard !match.isEnd else { return }
                    do {
                        try match.decrementPoints(for: side)
                    } catch {
                        showScoringError = true
                    }
                } label: {
                    Image(systemName: "minus")
                        .foregroundStyle(
                            teamColor
                        )
                }
                Spacer()

                Spacer()
                Button {
                    guard !match.isEnd,
                          let scoredSet = match.activeSet,
                          let scoredGame = scoredSet.activeGame
                    else { return }

                    do {
                        try match.incrementPoints(for: side)

                        if match.isEnd {
                            matchWin()
                        } else if scoredSet.isEnd {
                            setWin()
                        } else if scoredGame.isEnd {
                            gameWin()
                        }
                    } catch {
                        showScoringError = true
                    }
                } label: {
                    Image(systemName: "plus")
                        .foregroundStyle(
                            teamColor
                        )
                }
                Spacer()
            }
            .padding(8)
            .glassEffect(.regular, in: .capsule)
            .disabled(match.status != .inProgress || match.isEnd)

        }
        .alert("Não foi possível atualizar o placar", isPresented: $showScoringError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("A partida não tem um game ativo disponível para alterar a pontuação.")
        }
    }
}
