//
//  MatchRules.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// Rules chosen before the match starts.
nonisolated struct MatchRules: Codable, Equatable, Hashable {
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
