//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import SwiftData

nonisolated enum MatchFormat: Int, CaseIterable {
    case singles = 1
    case pairs = 2

    var playersPerTeam: Int { rawValue }
    var name: String { self == .singles ? "Individual" : "Duplas" }
}

/// Class do jogo em si.
///
/// Recebe o nome dos jogadores de cada time, as regras da partida definidas pelo usuário e inicia o histórico dos pontos da partida.
@Model
class Match {
    var id: UUID
    var teamA: [String]
    var teamB: [String]
    var teamAName: String = "Time A"
    var teamBName: String = "Time B"
    var rules: MatchRules
    var isCancelled: Bool = false
    
    var createdAt = Date.now
    
    /// Accumulated time spent on the active match screen, in seconds.
    var activeDuration: TimeInterval = 0
    
    /// The record of who won each point.
    ///
    /// - Important: Read freely, but change it only through ``MatchViewModel``,
    ///   which is responsible for enforcing the match rules.
    var history = PointHistory()
    
    /// The side serving the current game.
    ///
    /// The first server comes from ``MatchRules/firstServer``, chosen once when the match is created.
    /// After that, it alternates every finished game.
    var whoServes: Side {
        score.gamesPlayed.isMultiple(of: 2) ? rules.firstServer : rules.firstServer.opponent
    }
    
    /// The side that won the match, or `nil` while it is still being played.
    ///
    /// A side wins after reaching ``MatchRules/BestOf/setsToWin`` sets.
    var winner: Side? {
        guard !isCancelled else { return nil }
        let score = score
        let target = rules.bestOf.setsToWin
        if score.setA >= target { return .a }
        if score.setB >= target { return .b }
        return nil
    }

    /// A match ends when a side wins or the players cancel it.
    var isFinished: Bool { isCancelled || winner != nil }
    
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
    
    var format: MatchFormat? {
        guard teamA.count == teamB.count else { return nil }
        return MatchFormat(rawValue: teamA.count)
    }

    func teamName(for side: Side) -> String {
        side == .a ? teamAName : teamBName
    }

    init(teamA: [String], teamB: [String], rules: MatchRules,
         teamAName: String = "Time A", teamBName: String = "Time B") {
        self.id = UUID()
        self.teamA = teamA
        self.teamB = teamB
        self.teamAName = teamAName
        self.teamBName = teamBName
        self.rules = rules
        //self.whoServes = rules.firstServer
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
