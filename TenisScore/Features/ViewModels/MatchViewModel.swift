//
//  MatchViewModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class MatchViewModel {
    let match: Match
    
    init(match: Match) {
        self.match = match
    }
    
    func getTeam(by side: Side) -> [String] {
        return side == .a ? match.teamA : match.teamB
    }
    
    func addPoint(_ side: Side) {
        match.history.record(side)
//        print(match.score.pointA)
//        print("game: \(match.score.gameA)")
//        print("set: \(match.score.setA)")
    }
    func undo() { match.history.undo() }
    func redo() { match.history.redo() }
}
