////
////  Match2.swift
////  TenisScore
////
////  Created by Igor Carrasco on 02/12/26.
////
//
//import SwiftData
//import SwiftUI
//
///// Uma partida: configuração e histórico de pontos
//@Model
//final class Match {
//    var playersA: [String]
//    var playersB: [String]
//    var bestOf: Int
//    var hasTieBreak: Bool
//    var firstServer: Side
//    private(set) var history: [Side] = []
//    
//    /// Placar atual, calculado a partir do histórico.
//    var score: Score {
//        Score(history: history, bestOf: bestOf, hasTieBreak: hasTieBreak)
//    }
//    
//    /// Registra um ponto, se a partida não acabou.
//    func addPoint(to side: Side) {
//        guard score.winner == nil else { return }
//        history.append(side)
//    }
//    
//    /// Desfaz o último ponto.
//    func undo() {
//        _ = history.popLast()
//    }
//    
//    // init omitido
//    init(
//            playersA: [String],
//            playersB: [String],
//            bestOf: Int = 3,
//            hasTieBreak: Bool = true,
//            firstServer: Side = .a
//        ) {
//            self.playersA = playersA
//            self.playersB = playersB
//            self.bestOf = bestOf
//            self.hasTieBreak = hasTieBreak
//            self.firstServer = firstServer
//        }
//}
