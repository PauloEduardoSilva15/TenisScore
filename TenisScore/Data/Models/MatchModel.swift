//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import SwiftUI
import SwiftData
import Observation


/// One of the two sides of a match.
enum Side: Codable {
    case a, b
    /// The other side.
    var opponent: Side { self == .a ? .b : .a}
    
    var name: String {
        self == .a ? "Team A" : "Team B"
    }
    
    var color: Color {
        self == .a ? .team1 : .team2
    }
}

/// Rules chosen before the match starts.
struct MatchRules: Codable, Equatable, Hashable {
    enum BestOf: Int, Codable, Identifiable, CaseIterable {
        case three = 3, five = 5

        /// Sets required to win the match.
        var setsToWin: Int { rawValue / 2 + 1 }
        
        var id: Self { self }
        
        var name: String {
            switch self {
            case .three: "Melhor de três"
            case .five: "Melhor de cinco"
            }
        }
    }

    var bestOf: BestOf
    var usesTieBreak: Bool
    var firstServer: Side
}

/// The record of who won each point, with undo and redo.
///
/// Recording a new point discards the redo stack.
/// Há um detalhe: se você desfizer e marcar um ponto novo, o undone é apagado. Senão, o refazer traria de volta um ponto de um "futuro" que não existe mais.
struct PointHistory: Codable {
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
class Score {
    /// Inicia o placar Score com a pontuação de pontos, games e sets zerada para cada time.
    private(set) var pointA = 0, pointB = 0
    private(set) var gameA = 0, gameB = 0
    private(set) var setA = 0, setB = 0
    
    /// Whether sets are decided by a tie-break at 6-6.
    private let usesTieBreak: Bool

    /// Whether the current game is a tie-break.
    var isTieBreak: Bool { usesTieBreak && gameA == 6 && gameB == 6 }

    init(usesTieBreak: Bool = true) {
        self.usesTieBreak = usesTieBreak
    }

    /// Função que adiciona pontos para um time a partir do lado que pontuou.
    ///
    /// Também verifica se há condição para vencer um game.
    func add(_ side: Side) {
        if side == .a { pointA += 1 } else { pointB += 1 }
        gameWon()
    }
    
    func points(for side: Side) -> Int {
        return side == .a ? pointA : pointB
    }
    
    func games(for side: Side) -> Int {
        return side == .a ? gameA : gameB
    }
    
    func sets(for side: Side) -> Int {
        return side == .a ? setA : setB
    }

    /// Verifica se alguém venceu o game
    ///
    /// max() compara e retorna o maior valor dentre os argumentos.
    /// abs() retorna o valor absoluto (positivo) do resultado. Se resultado for -4, abs retorna 4.
    /// Também verifica se há condição de alguém vencer um set.
    /// Closes the game when a side has at least 4 points and leads by 2.
    /// Closes a game (4 points) or tie-break (7 points), both with a lead of 2.
    private func gameWon() {
        let wasTieBreak = isTieBreak
        let minimum = wasTieBreak ? 7 : 4
        guard max(pointA, pointB) >= minimum, abs(pointA - pointB) >= 2 else { return }
        if pointA > pointB { gameA += 1 } else { gameB += 1 }
        pointA = 0
        pointB = 0
        setWon(byTieBreak: wasTieBreak)
    }

    /// Verifica se alguém venceu o set
    /// Closes the set after a tie-break, or at 6 games with a lead of 2.
    private func setWon(byTieBreak: Bool) {
        guard byTieBreak || (max(gameA, gameB) >= 6 && abs(gameA - gameB) >= 2) else { return }
//        guard gameA == 6 || gameB == 6 else { return }
        if gameA > gameB { setA += 1 } else { setB += 1 }
//        if gameA == 6 { setA += 1 } else { setB += 1 }
        gameA = 0
        gameB = 0
    }
}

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
        var score = Score(usesTieBreak: rules.usesTieBreak)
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
