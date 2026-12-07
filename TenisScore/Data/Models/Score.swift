//
//  Score.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// Match não guarda mais o placar. Ele guarda o histórico, e o placar é recontado a partir dele.
nonisolated class Score {
    /// Inicia o placar Score com a pontuação de pontos, games e sets zerada para cada time.
    private(set) var pointA = 0, pointB = 0
    private(set) var gameA = 0, gameB = 0
    private(set) var setA = 0, setB = 0
    
    /// Whether sets are decided by a tie-break at 6-6.
    private let usesTieBreak: Bool

    /// Whether the current game is a tie-break.
    var isTieBreak: Bool { usesTieBreak && gameA == 6 && gameB == 6 }
    
    /// Total of games finished in the whole match, across all sets.
    private(set) var gamesPlayed = 0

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
        gamesPlayed += 1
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
