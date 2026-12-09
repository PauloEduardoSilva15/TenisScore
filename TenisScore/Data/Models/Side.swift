//
//  Side.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation
import SwiftUI

/// One of the two sides of a match.
///
/// A side is a team, not a person: it holds one player in singles and two in doubles.
/// The scoreing logic uses it to say who won a point, who is serving and who won the match.
nonisolated enum Side: Codable {
    /// The first side, matching ``Match/teamA``.
    case a
    /// The second side, matching ``Match/teamB``.
    case b
    
    /// The other side of the court.
    var opponent: Side { self == .a ? .b : .a}
   
    /// A generic English label for the side.
    ///
    /// This is not the name chosen by the user. To show that one, use ``Match/teamName(for:)``.
    var name: String {
        self == .a ? "Time A" : "Time B"
    }
    
    /// The color that identifies this side in the interface.
    @MainActor var color: Color {
        self == .a ? .team1 : .team2
    }
}
