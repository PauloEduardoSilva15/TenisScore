//
//  PreviewData.swift
//  TenisScore
//
//  Created by Igor Carrasco on 30/11/26.
//

import SwiftUI

private let players: [String] = ["Jog 1", "jog 2"]

private let previewMatch: Match = Match(teamA: players, teamB: players, rules: MatchRules(bestOf: .five, usesTieBreak: false, firstServer: .a))

extension MatchViewComponent {
    static var preview: Match {
        previewMatch
    }
}
