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
    
    /// The side that won the match, if any.
    var winner: Side? { match.winner }

    /// Whether the match is over.
    var isFinished: Bool { match.isFinished }

    func getTeam(by side: Side) -> [String] {
        return side == .a ? match.teamA : match.teamB
    }
    
    func points(for side: Side) -> Int {
        return side == .a ? match.score.pointA : match.score.pointB
    }
    
    func games(for side: Side) -> Int {
        return side == .a ? match.score.gameA : match.score.gameB
    }
    
    func sets(for side: Side) -> Int {
        return side == .a ? match.score.setA : match.score.setB
    }
    
    /// Records a point, unless the match is already over.
    ///
    /// - Parameter side: The side that won the point.
    func addPoint(_ side: Side) {
        guard !isFinished else { return }
        match.history.record(side)
    }

    func undo() { match.history.undo() }
    func redo() { match.history.redo() }
}
