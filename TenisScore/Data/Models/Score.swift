////
////  Score.swift
////  TenisScore
////
////  Created by Igor Carrasco on 02/12/26.
////
//
////
////  Score.swift
////  TenisScore
////
////  Created by Igor Carrasco on 25/11/26.
////
//
//import Foundation
//
///// Um dos lados da quadra
//enum Side: Int, Codable {
//    case a, b
//    
//    /// O lado adversário
//    var opponent: Side { self == .a ? .b : .a}
//}
//
///// Placar de um único game, normal ou tie-break.
/////
///// Vence quem atingir o mínimo de pontos (4 no game normal,
///// 7 no tie-break) com pelo menos 2 de diferença.
//struct GameScore {
//    /// Pontos lado A
//    private(set) var a = 0
//    /// Pontos lado B
//    private(set) var b = 0
//    /// Indica se este game é um tie-break
//    let isTieBreak: Bool
//    
//    /// Cria um game zerado
//    /// - Parameter isTieBreak: `true` para um tie-break
//    init(isTieBreak: Bool = false) {
//        self.isTieBreak = isTieBreak
//    }
//    
//    /// Vencedor de um game, ou `nil` se ainda está em andamento
//    var winner: Side? {
//        let target = isTieBreak ? 7 : 4
//        guard max(a, b) >= target, abs(a - b) >= 2 else { return nil }
//        return a > b ? .a : .b
//    }
//    
//    /// Quantidade de pontos de um lado
//    /// - Parameter side: O lado consultado.
//    func points(for side: Side) -> Int {
//        side == .a ? a : b
//    }
//    
//    /// Texto do placar de um game em andamento.
//    ///
//    /// No game normal retorna `0`, `15`, `30`, `40` ou `AD`.
//    /// No tie-break retorna o número de pontos.
//    /// - Parameter side: O lado consultado.
//    func label(for side: Side) -> String {
//        let own = points(for: side)
//        let other = points(for: side.opponent)
//        
//        if isTieBreak { return "\(own)" }
//        if own > other && own >= 4 && other >= 3 { return "AD" }
//        return ["0", "15", "30", "40"][min(own, 3)]
//    }
//    
//    /// Registra um ponto: É ignorado se o jogo já terminou
//    /// - Parameter side: O lado que marcou
//    mutating func addPoint(to side: Side) {
//        guard winner == nil else { return }
//        if side == .a {
//            a += 1
//        } else {
//            b += 1
//        }
//    }
//}
//
///// Placar de uma partida, calculado a partir do histórico de pontos.
/////
///// Nesta etapa calcula apenas games. Sets, tie-break e
///// vencedor da partida entram nos próximos passos.
//struct Score {
//    /// Game em andamento.
//    private(set) var game = GameScore()
//    /// Vencedores dos games encerrados, em ordem.
//    private(set) var gamesWon: [Side] = []
//    /// Vencedor da partida. Sempre `nil` até a regra de sets existir.
//    let winner: Side? = nil
//    
//    /// Reconstrói o placar ponto a ponto.
//    /// - Parameters:
//    ///   - history: Quem ganhou cada ponto, em ordem.
//    ///   - bestOf: Melhor de 3 ou 5 sets (ainda não usado).
//    ///   - hasTieBreak: Se há tie-break no 6×6 (ainda não usado).
//    init(history: [Side], bestOf: Int, hasTieBreak: Bool) {
//        for side in history {
//            game.addPoint(to: side)
//            
//            if let gameWinner = game.winner {
//                gamesWon.append(gameWinner)
//                game = GameScore()
//            }
//        }
//    }
//}
// 
