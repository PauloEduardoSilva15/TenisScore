//
//  EndMatchView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 23/11/26.
//

import SwiftUI
import ConfettiSwiftUI

/// View that appears when an stage of the match ends, showing the winner of the current stage.
struct EndStageView: View {
    @Environment(AppRouter.self) private var router

    let match: Match
    let result: StageResult

    @State private var trigger: Int = 40

    var body: some View {
        ZStack {
            AppBackgroundImg(Image("AppBackgroundImg"))

            VStack {
                Spacer()
                WinnerCardView(match: match, result: result)
                Spacer()
                
                Button {
                    if result.stage == .match {
                        router.popAll()
                    } else {
                        router.pop()
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(result.stage == .match ? "Voltar para meus Jogos" : "Iniciar próximo Game")
                        Image(systemName: "tennis.racket")
                    }
                    .font(.body.weight(.medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(.btnBackground, in: Capsule())
                    .glassEffect(.regular.tint(.btnBackground).interactive(), in: Capsule())
                }
                .buttonStyle(.plain)
                
            }
            .padding()
        }
        .confettiCannon(trigger: $trigger, num: 500, confettiSize: 10, rainHeight: 1000.0, radius: 450)
        .onAppear {
            trigger += 40
        }
    }
}

