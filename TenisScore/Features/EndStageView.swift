////
////  EndMatchView.swift
////  TenisScore
////
////  Created by Igor Carrasco on 23/11/26.
////
//
//import SwiftUI
//import ConfettiSwiftUI
//
//struct EndStageView: View {
//    @Environment(AppRouter.self) private var router
//
//    let match: Match
////    let result: ScoringResult
//
//    @State private var trigger: Int = 40
//
//    var body: some View {
//        ZStack {
//            AppBackgroundImg(Image("AppBackgroundImg"))
//
////            VStack(spacing: 250) {
////                WinnerCardView(match: match, result: result)
////                ConfirmButton(result.isMatch ? "Voltar para o começo" : "Continuar partida") {
////                    if result.isMatch {
////                        router.popAll()
////                    } else {
////                        router.pop()
////                    }
////                }
////            }
////            .padding()
////            .padding(.top, 250)
//        }
//        .ignoresSafeArea()
//        .confettiCannon(trigger: $trigger, num: 500, confettiSize: 10, rainHeight: 1000.0, radius: 450)
//        .onAppear {
//            trigger += 40
//        }
//    }
//}
//
////#Preview {
////    if let match = try? Match(
////        players: [Player(name: "Player 1"), Player(name: "Player 2")],
////        playerQuantity: .singles,
////        setQuantity: .three,
////        randomizePlayers: false
////    ) {
////        EndStageView(
////            match: match,
////            result: .set(winnerName: match.teamA.name, setNumber: 1)
////        )
////        .environment(AppRouter())
////    }
////}
