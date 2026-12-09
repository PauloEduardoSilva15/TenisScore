//
//  MatchScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 27/11/26.
//

import SwiftUI

/// Team card square with team color, team name and score.
struct MatchScoreView: View {
    let viewModel: MatchViewModel
    let side: Side
    
    
    @ScaledMetric(relativeTo: .title) private var scoreSize = 66

    @State private var showScoringError = false

    var body: some View {
        VStack {
            VStack {
                Spacer(minLength: 0)
                Text(viewModel.match.teamName(for: side))
                    .font(.callout)
                    .fontWeight(.semibold)
                Text(
                    viewModel.formattedPoints(for: side)
                )
                .contentTransition(.numericText())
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
            .background {
                RoundedRectangle(cornerRadius: 30)
                    .fill(side.color)
                    .glassEffect(.regular.tint(side.color).interactive(), in: .rect(cornerRadius: 30))
            }
        }
        .foregroundStyle(.white)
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
