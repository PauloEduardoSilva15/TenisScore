//
//  MatchModel.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//

import Foundation
import SwiftData

/// The number of players on each team.
nonisolated enum MatchFormat: Int, CaseIterable {
    /// One player per team.
    case singles = 1
    /// Two players per team.
    case pairs = 2

    /// How many players each team has.
    var playersPerTeam: Int { rawValue }
    
    /// The label shown to the user, in Portuguese
    var name: String { self == .singles ? "Individual" : "Duplas" }
}

/// A tennis match, saved with SwiftData.
///
/// A match holds the two teams, the ``MatchRules`` chosen by the user and the
///  ``PointHistory`` of the points played.
///
///  ## How the score works
///
///  The match stores only who won each point. Everything else, such as ``score``,
///  ``whoServes`` and ``winner``, is computed from ``history``. This keeps a single
///  source of truth, so undo and redo never leave the scoreboard inconistent.
///
///  - Note: These computed properties replay the whole history on every access.
///  When reading several values from ``score``, store it in a local constant first.
@Model
class Match {
    /// The unique identifier of the match.
    var id: UUID
    
    /// The player names of side A.
    var teamA: [String]
    
    /// The player names of side B.
    var teamB: [String]
    
    /// The display name of  side A.
    var teamAName: String = "Time A"
    
    /// The display name of side B.
    var teamBName: String = "Time B"
    
    /// The rules chosen when the match was created.
    var rules: MatchRules
    
    /// Whether the players abandoned the match. A cancelled match has no ``winner``
    var isCancelled: Bool = false
    
    /// When the match was created.
    var createdAt = Date.now
    
    /// Accumulated time spent on the active match screen, in seconds.
    var activeDuration: TimeInterval = 0
    
    /// The record of who won each point.
    ///
    /// - Important: Read freely, but change it only through ``MatchViewModel``,
    ///   which is responsible for enforcing the match rules.
    var history = PointHistory()
    
    /// The side serving the current game.
    ///
    /// ``MatchRules/firstServer`` serves the first game, and the serve then
    /// alternates after every finished game.
    ///
    /// - Note: The serve does not rotate during a tie-break, and in doubles this
    /// identifies the serving team, not the individual player.
    var whoServes: Side {
        score.gamesPlayed.isMultiple(of: 2) ? rules.firstServer : rules.firstServer.opponent
    }
    
    /// The name of the player serving the current game.
    ///
    /// Teams alternate every game, and the players of each team take turns
    /// serving in the order they were entered.
    var serverName: String {
        let players = whoServes == .a ? teamA : teamB
        guard !players.isEmpty else { return "" }
        return players[(score.gamesPlayed / 2) % players.count]
    }
    
    /// The side that won the match.
    ///
    /// A side wins after reaching ``MatchRules/BestOf/setsToWin`` sets,
    /// The value is `nil`while the match is being played or if it was cancelled.
    var winner: Side? {
        guard !isCancelled else { return nil }
        let score = score
        let target = rules.bestOf.setsToWin
        if score.setA >= target { return .a }
        if score.setB >= target { return .b }
        return nil
    }

    /// Wheteher the match is over, either because a side won or because it was cancelled.
    var isFinished: Bool { isCancelled || winner != nil }
    
    /// The number of the current game within the current set, starting at 1.
    var curGameNum: Int {
        self.score.gameA + self.score.gameB + 1
    }
    
    /// The current scoreboard, rebuilt from ``history``.
    var score: Score {
        let score = Score(usesTieBreak: rules.usesTieBreak)
        for side in self.history.points {
            score.add(side)
        }
        return score
    }
    
    /// The format of the match, based on the team sizes.
    ///
    /// The value is `nil` if the teams have different sizes or a size other than one or two.
    var format: MatchFormat? {
        guard teamA.count == teamB.count else { return nil }
        return MatchFormat(rawValue: teamA.count)
    }

    /// Returns the display name of a side.
    ///
    /// - Parameter side: The side to look up.
    /// - Returns: ``teamAName`` or ``teamBName``
    func teamName(for side: Side) -> String {
        side == .a ? teamAName : teamBName
    }

    /// Creates a new match with no points played.
    ///
    /// - Parameters:
    ///     - teamA: The player names of side A.
    ///     - teamB: The playe names of side B.
    ///     - rules: the rules of the match.
    ///     - teamAName: The display name of side A.
    ///     - teamBName: The display name of side B.
    init(teamA: [String], teamB: [String], rules: MatchRules,
         teamAName: String = "Time A", teamBName: String = "Time B") {
        self.id = UUID()
        self.teamA = teamA
        self.teamB = teamB
        self.teamAName = teamAName
        self.teamBName = teamBName
        self.rules = rules
    }
}
