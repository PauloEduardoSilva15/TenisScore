//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import SwiftData

/// Class do jogo em si.
///
/// Recebe o nome dos jogadores de cada time, as regras da partida definidas pelo usuário e inicia o histórico dos pontos da partida.
@Model
class Match {
    var id: UUID
    var teamA: [String]
    var teamB: [String]
    var rules: MatchRules
    
    /// The record of who won each point.
    ///
    /// - Important: Read freely, but change it only through ``MatchViewModel``,
    ///   which is responsible for enforcing the match rules.
    var history = PointHistory()
    
    var whoServes: Side
    
    /// The side that won the match, or `nil` while it is still being played.
    ///
    /// A side wins after reaching ``MatchRules/BestOf/setsToWin`` sets.
    var winner: Side? {
        let score = score
        let target = rules.bestOf.setsToWin
        if score.setA >= target { return .a }
        if score.setB >= target { return .b }
        return nil
    }

    /// Whether the match already has a winner.
    var isFinished: Bool { winner != nil }
    
    var curGameNum: Int {
        self.score.gameA + self.score.gameB + 1
    }
    
    var score: Score {
        let score = Score(usesTieBreak: rules.usesTieBreak)
        for side in self.history.points {
            score.add(side)
        }
        return score
    }
    
    init(teamA: [String], teamB: [String], rules: MatchRules) {
        self.id = UUID()
        self.teamA = teamA
        self.teamB = teamB
        self.rules = rules
        self.whoServes = rules.firstServer
    }
    
//    func getTeam(by side: Side) -> [String] {
//        return side == .a ? self.teamA : self.teamB
//    }
//    
//    func addPoint(_ side: Side) { self.history.record(side) }
//    func undo() { self.history.undo() }
//    func redo() { self.history.redo() }
}

//#Playground {
//    var match = Match(teamA: ["f"], teamB: ["s"])
//    for _ in 1...2{
//        for _ in 1...4{
//            match.addA()
//        }
//        for _ in 1...4{
//            match.addB()
//        }
//        
//    }
//}
