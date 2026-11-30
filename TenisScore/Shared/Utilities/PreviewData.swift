//
//  PreviewData.swift
//  TenisScore
//
//  Created by Igor Carrasco on 30/11/26.
//

import SwiftUI

private let players: [Player] = [Player(name: "Jog 1"), Player(name: "jog 2")]

private let previewMatch: Match = try! Match(players: players, playerQuantity: .singles, setQuantity: .three)

extension MatchViewComponent {
    static var preview: Match {
        previewMatch
    }
}
