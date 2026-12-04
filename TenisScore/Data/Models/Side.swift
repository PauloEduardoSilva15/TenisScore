//
//  Side.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation
import SwiftUI

/// One of the two sides of a match.
nonisolated enum Side: Codable {
    case a, b
    /// The other side.
    var opponent: Side { self == .a ? .b : .a}
    
    var name: String {
        self == .a ? "Team A" : "Team B"
    }
    
    @MainActor var color: Color {
        self == .a ? .team1 : .team2
    }
}
