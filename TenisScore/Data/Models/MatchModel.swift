//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import Playgrounds


/// One of the two sides of a match.
enum Side: Codable {
    case a, b
    /// The other side.
    var opponent: Side { self == .a ? .b : .a}
}

/// Rules chosen before the match starts.
struct MatchRules: Codable, Equatable {
    enum BestOf: Int, Codable {
        case three = 3, five = 5

        /// Sets required to win the match.
        var setsToWin: Int { rawValue / 2 + 1 }
    }

    var bestOf: BestOf
    var usesTieBreak: Bool
    var firstServer: Side
}

/// The record of who won each point, with undo and redo.
/// Há um detalhe: se você desfizer e marcar um ponto novo, o undone é apagado. Senão, o refazer traria de volta um ponto de um "futuro" que não existe mais.
struct PointHistory: Codable, Equatable {
    /// Points in the order they were played.
    private(set) var points: [Side] = []
    private var undone: [Side] = []

    /// Adds a point and discards anything that could be redone.
    mutating func record(_ side: Side) {
        points.append(side)
        undone.removeAll()
    }

    /// Removes the last point, if there is one.
    mutating func undo() {
        guard let last = points.popLast() else { return }
        undone.append(last)
    }

    /// Restores the last undone point, if there is one.
    mutating func redo() {
        guard let last = undone.popLast() else { return }
        points.append(last)
    }
}

/// Match não guarda mais o placar. Ele guarda o histórico, e o placar é recontado a partir dele.
struct Score {
    private(set) var pontoA = 0, pontoB = 0
    private(set) var gameA = 0, gameB = 0
    private(set) var setA = 0, setB = 0

    mutating func add(_ side: Side) {
        if side == .a { pontoA += 1 } else { pontoB += 1 }
        gameWon()
    }

    private mutating func gameWon() {
        guard pontoA == 4 || pontoB == 4 else { return }
        if pontoA == 4 { gameA += 1 } else { gameB += 1 }
        pontoA = 0
        pontoB = 0
        setWon()
    }

    private mutating func setWon() {
        guard gameA == 6 || gameB == 6 else { return }
        if gameA == 6 { setA += 1 } else { setB += 1 }
        gameA = 0
        gameB = 0
    }
}

struct Match {
    var teamA: [String]
    var teamB: [String]
    var rules: MatchRules
    private(set) var history = PointHistory()
    
    init(teamA: [String], teamB: [String], rules: MatchRules) {
        self.teamA = teamA
        self.teamB = teamB
        self.rules = rules
    }
    
    var score: Score {
        var score = Score()
        for side in history.points {
            score.add(side)
        }
        return score
    }
    
    mutating func addPoint(_ side: Side) { history.record(side) }
    mutating func undo() { history.undo() }
    mutating func redo() { history.redo() }
}

#Playground {
    var match = Match(teamA: ["f"], teamB: ["s"])
    for _ in 1...2{
        for _ in 1...4{
            match.addA()
        }
        for _ in 1...4{
            match.addB()
        }
        
    }
}
