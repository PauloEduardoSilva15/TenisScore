//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import SwiftUI
import Playgrounds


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
/// Há um detalhe: se você desfizer e marcar um ponto novo, o undone é apagado. Senão, o refazer traria de volta um ponto de um "futuro" que não existe mais.
class PointHistory {
    /// Points in the order they were played.
    private(set) var points: [Side] = []
    private var undone: [Side] = []

    /// Adds a point and discards anything that could be redone.
    func record(_ side: Side) {
        points.append(side)
        undone.removeAll()
    }

    /// Removes the last point, if there is one.
    func undo() {
        guard let last = points.popLast() else { return }
        undone.append(last)
    }

    /// Restores the last undone point, if there is one.
    func redo() {
        guard let last = undone.popLast() else { return }
        points.append(last)
    }
}

/// Match não guarda mais o placar. Ele guarda o histórico, e o placar é recontado a partir dele.
class Score {
    /// Inicia o placar Score com a pontuação de pontos, games e sets zerada para cada time.
    private(set) var pontoA = 0, pontoB = 0
    private(set) var gameA = 0, gameB = 0
    private(set) var setA = 0, setB = 0

    /// Função que adiciona pontos para um time a partir do lado que pontuou.
    ///
    /// Também verifica se há condição para vencer um game.
    func add(_ side: Side) {
        if side == .a { pontoA += 1 } else { pontoB += 1 }
        gameWon()
    }
    
    func points(for side: Side) -> Int {
        return side == .a ? pontoA : pontoB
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
    private func gameWon() {
        guard max(pontoA, pontoB) >= 4, abs(pontoA - pontoB) >= 2 else { return }
        if pontoA > pontoB { gameA += 1 } else { gameB += 1 }
        pontoA = 0
        pontoB = 0
        setWon()
    }

    /// Verifica se alguém venceu o set
    private func setWon() {
        guard gameA == 6 || gameB == 6 else { return }
        if gameA == 6 { setA += 1 } else { setB += 1 }
        gameA = 0
        gameB = 0
    }
}

/// Class do jogo em si.
///
/// Recebe o nome dos jogadores de cada time, as regras da partida definidas pelo usuário e inicia o histórico dos pontos da partida.
class Match {
    var teamA: [String]
    var teamB: [String]
    var rules: MatchRules
    private(set) var history = PointHistory()
    
    var whoServes: Side
    
    var curGameNum: Int {
        self.score.gameA + self.score.gameB + 1
    }
    
    var score: Score {
        var score = Score()
        for side in self.history.points {
            score.add(side)
        }
        return score
    }
    
    init(teamA: [String], teamB: [String], rules: MatchRules) {
        self.teamA = teamA
        self.teamB = teamB
        self.rules = rules
        self.whoServes = rules.firstServer
    }
    
    func getTeam(by side: Side) -> [String] {
        return side == .a ? self.teamA : self.teamB
    }
    
    func addPoint(_ side: Side) { self.history.record(side) }
    func undo() { self.history.undo() }
    func redo() { self.history.redo() }
}



extension Match: Hashable {
    static func == (lhs: Match, rhs: Match) -> Bool {
        lhs === rhs
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(self))
    }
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
