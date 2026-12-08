//
//  MatchRules.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// The rules chosen before the match starts.
nonisolated struct MatchRules: Codable, Equatable, Hashable {
    /// The maximum number of sets a match can have.
    enum BestOf: Int, Codable, Identifiable, CaseIterable {
        /// Best of three: the first side to win two sets win the match.
        /// Best of five: the first side to win three sets wins the match.
        case three = 3, five = 5

        /// Sets required to win the match.
        var setsToWin: Int { rawValue / 2 + 1 }
        
        /// The identity of the option, used by SwiftUI lists and pickers.
        var id: Self { self }
        
        /// The label shown to the user.
        var name: String {
            switch self {
            case .three: "3 Sets"
            case .five: "5 Sets"
            }
        }
    }

    /// The length of the match.
    var bestOf: BestOf
    
    /// Whether a set tied at 6-6 is decided by a tie-break.
    ///
    /// When `false`, the set continues intul one side leads by two games.
    var usesTieBreak: Bool
    
    /// The side that serves the first game of the match.
    var firstServer: Side
}
