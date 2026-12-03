//
//  MatchScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 27/11/26.
//

import SwiftUI

struct MatchScoreView: View {
//    var match: Match
    let viewModel: MatchViewModel
    let side: Side
    
    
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
                Text("\(viewModel.getTeam(by: side))")
                    .font(.callout)
                    .fontWeight(.semibold)
                Text(
                    viewModel.match.score.points(for: side),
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
                side.color,
                in: .rect(cornerRadius: 30)
            )
            .glassEffect(
                .regular.tint(side.color),
                in: .rect(cornerRadius: 30)
            )

            HStack {
                //                Spacer()
                //                Button {
                ////                    guard !match.isEnd else { return }
                //                    do {
                //                        try match.decrementPoints(for: side)
                //                    } catch {
                //                        showScoringError = true
                //                    }
                //                } label: {
                //                    Image(systemName: "minus")
                //                        .foregroundStyle(
                //                            side.color
                //                        )
                //                }
                //                Spacer()
                //
                //                Spacer()
                Button {
                    //                    guard !match.isEnd else { return }

                    viewModel.addPoint(side)
                } label: {
                    Image(systemName: "plus")
                        .foregroundStyle(
                            side.color
                        )
                }
                .disabled(viewModel.isFinished)
                Spacer()
            }
            .padding(8)
            .glassEffect(.regular, in: .capsule)
            //            .disabled(match.status != .inProgress || match.isEnd)

        }
        .alert(
            "Não foi possível atualizar o placar",
            isPresented: $showScoringError
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(
                "A partida não tem um game ativo disponível para alterar a pontuação."
            )
        }
    }
}
