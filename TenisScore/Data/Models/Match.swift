////
////  Match.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
//
///// A persisted match that coordinates point scoring, game transitions, and set wins.
/////
///// ## Overview
/////
///// A match owns two sides, its format settings, completed-set counters, and one
///// ``activeSet`` reference. Each set manages its current game and completed-game
///// totals. The active references are replaced as play advances; these models do
///// not expose ordered arrays of completed games or sets as a match history.
/////
///// Use ``incrementPoints(for:)`` to score. It updates the active game, records
///// any game win, and either starts the next game, starts the next set, or marks
///// the match completed. It returns a ``ScoringResult`` describing the highest-level
///// completion so the UI can show the correct winner after active references advance.
/////
///// A best-of-three match ends when a side wins two sets; best-of-five requires
///// three. ``decrementPoints(for:)`` corrects points only in the current playable
///// game and does not undo completed games or sets.
/////
///// Initialization creates a playable model graph but does not insert it into a
///// SwiftData model context. The caller is responsible for persistence.
//@Model
//final class Match {
//    /// The unique identifier for this match.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    
//    /// The stored lifecycle status, set to completed when scoring produces a match winner.
//    var status: MatchStatus
//    
//    /// Whether sets created by this match use a tie-break game at 6–6.
//    var tieBreaker: Bool
//    
//    /// The date when the match was initialized.
//    var date: Date
//    
//    /// The singles or doubles format used to construct the sides.
//    var playerQuantity: MatchPlayerQuantity
//    
//    /// The best-of format, which determines how many set wins are required.
//    var setQuantity: MatchSetQuantity
//    
//    /// The first side created for this match.
//    var teamA: MatchSide
//    
//    /// The second side created for this match.
//    var teamB: MatchSide
//    
//    /// The current set; the final set is retained when the match ends.
//    var activeSet: MatchSet?
//    
//    /// The number of completed sets credited to the first side.
//    private(set) var teamASetsWon: Int = 0
//    
//    /// The number of completed sets credited to the second side.
//    private(set) var teamBSetsWon: Int = 0
//    
//    /// Completed-set totals keyed by each side’s identity.
//    var setsPerTeam: [MatchSide: Int] {
//        [teamA: teamASetsWon, teamB: teamBSetsWon]
//    }
//    
//    /// The number of recorded set wins plus one.
//    ///
//    /// During play, this is the active set’s one-based number. After completion, it
//    /// is one greater than the number of sets played; use ``ScoringResult`` to display
//    /// the number of a set that just ended.
//    var curSetNum: Int {
//
//        return teamASetsWon + teamBSetsWon + 1
//    }
//    
//    /// Whether the set-win totals produce a winner, independently of the stored status.
//    var isEnd: Bool {
//        winner != nil
//    }
//    
//    /// The side with more completed-set wins.
//    ///
//    /// When the totals are tied, this property returns ``teamB`` rather than `nil`.
//    /// It does not compare games or points within the active set.
//    var whoIsWinning: MatchSide {
//
//        // dont care if it is equal
//        return setsPerTeam[teamA] ?? 0 > setsPerTeam[teamB] ?? 0 ? teamA : teamB
//
//    }
//    
//    /// The side with a majority of the configured maximum sets, or `nil` if neither has won.
//    var winner: MatchSide? {
//        let setsNeeded = setQuantity.rawValue / 2 + 1
//
//        return setsPerTeam.first {
//            $0.value >= setsNeeded
//        }?.key
//    }
//    
//    /// Creates a match with two sides, zero set wins, and its first set and game.
//    ///
//    /// - Parameters:
//    ///   - players: Exactly two players for singles or four for doubles.
//    ///   - playerQuantity: The number of players per side.
//    ///   - setQuantity: The best-of-three or best-of-five format.
//    ///   - tieBreaker: Whether each set uses a tie-break at 6–6. Defaults to `true`.
//    ///   - randomizePlayers: Whether to randomize team membership. Defaults to `true`.
//    ///   - teamNames: Names for the two sides, in creation order.
//    /// - Throws: ``MatchSide/MatchSideError/wrongNumberOfPlayer`` when the player count
//    ///   does not match the selected format.
//    /// - Precondition: `teamNames` must contain at least two elements.
//    init(
//        players: [Player],
//        playerQuantity: MatchPlayerQuantity,
//        setQuantity: MatchSetQuantity,
//        tieBreaker: Bool = true,
//        randomizePlayers: Bool = true,
//        teamNames: [String] = ["Team 1", "Team 2"]
//    ) throws {
//        self.status = .inProgress
//        self.tieBreaker = tieBreaker
//        self.date = Date()
//        self.playerQuantity = playerQuantity
//        self.setQuantity = setQuantity
//
//        let sides = try MatchSide.makeSides(
//            teamNames: teamNames,
//            players: players,
//            playerQuantity: playerQuantity,
//            randomizePlayers: randomizePlayers
//        )
//
//        self.teamA = sides[0]
//        self.teamB = sides[1]
//        self.activeSet = MatchSet(matchSides: sides, useTieBreaker: tieBreaker)
//    }
//    
//    /// Returns a side’s completed-set total.
//    ///
//    /// - Parameter side: The side to look up by its identity.
//    /// - Returns: Its set wins, or zero for a side outside this match.
//    func setsWon(by side: MatchSide) -> Int {
//        return setsPerTeam[side] ?? 0
//    }
//    
//    /// Replaces the active set with a fresh set using the match’s sides and tie-break setting.
//    private func startNextSet() {
//        activeSet = MatchSet(
//            matchSides: [teamA, teamB],
//            useTieBreaker: tieBreaker
//        )
//    }
//    
//    /// Asks a set to advance its game and prints any transition error.
//    ///
//    /// - Parameter set: The set containing the just-completed game.
//    private func startNextGame(in set: MatchSet) {
//        do {
//            try set.startNextGame()
//        } catch {
//            print(error.localizedDescription)
//        }
//    }
//
//    /// Returns the current set and game only while both remain playable.
//    ///
//    /// - Throws: ``MatchError/matchFinished`` for a completed match, a non-playing
//    ///   status, a missing active reference, or an already-finished active set or game.
//    private func activeSetAndGame() throws -> (MatchSet, Game) {
//        guard status == .inProgress, winner == nil,
//            let set = activeSet, !set.isEnd,
//            let game = set.activeGame, !game.isEnd
//        else { throw MatchError.matchFinished }
//        return (set, game)
//    }
//    
//    /// Adds a point and advances the match when a game, set, or match ends.
//    ///
//    /// The completed game is counted before evaluating the set winner. A completed
//    /// set updates the match’s set-win counters before evaluating the match winner.
//    /// For a game or set result, the next active game or set is created before this
//    /// method returns. For a match result, ``status`` becomes ``MatchStatus/completed``
//    /// and the final active references remain available.
//    ///
//    /// - Parameter side: The participating side to score for. An unknown side does
//    ///   not receive points.
//    /// - Returns: `nil` if play continues in the same game; otherwise a snapshot of
//    ///   the completed match, set, or game, in that precedence order.
//    /// - Throws: ``MatchError/matchFinished`` if the match has no playable active
//    ///   set and game, including missing active references or a non-playing status.
//    @discardableResult
//    func incrementPoints(for side: MatchSide) throws -> ScoringResult? {
//        let (set, game) = try activeSetAndGame()
//        let gameNumber = set.curGameNum
//        let setNumber = curSetNum
//        game.incrementPoint(for: side)
//
//        guard let gameWinner = game.winner else { return nil }
//
//        set.recordCompletedGame()
//        if let setWinner = set.winner {
//            if setWinner.id == teamA.id {
//                teamASetsWon += 1
//            } else {
//                teamBSetsWon += 1
//            }
//            if let matchWinner = winner {
//                status = .completed
//                return .match(winnerName: matchWinner.name)
//            } else {
//                startNextSet()
//                return .set(winnerName: setWinner.name, setNumber: setNumber)
//            }
//        } else {
//            startNextGame(in: set)
//            return .game(winnerName: gameWinner.name, gameNumber: gameNumber)
//        }
//    }
//    
//    /// Removes one point from a side in the current playable game.
//    ///
//    /// Scores do not fall below zero. An unknown side has no effect. This operation
//    /// does not return to an earlier game or reverse completed-game or set totals.
//    ///
//    /// - Parameter side: The side whose current-game score should decrease.
//    /// - Throws: ``MatchError/matchFinished`` if no playable active set and game are available.
//    func decrementPoints(for side: MatchSide) throws {
//        let (_, game) = try activeSetAndGame()
//        game.decrementPoint(for: side)
//    }
//}
//
//extension Match {
//    /// An error preventing a point mutation in the match.
//    enum MatchError: String, Error {
//        /// The match cannot be scored, either because it ended or its active state is not playable.
//        case matchFinished = "Match has already finished"
//    }
//}
//
///// The persisted lifecycle status of a match.
/////
///// ## Overview
/////
///// Matches begin in progress. Scoring sets the status to completed when a side
///// wins the required number of sets. ``Match/isEnd`` derives completion from
///// set totals, so assigning this status alone does not create a winner.
//enum MatchStatus: String, Codable {
//    /// The match is available for scoring, provided its active set and game are playable.
//    case inProgress
//    /// The match is marked as completed and point mutations are rejected.
//    case completed
//}
//
///// The number of players on each side.
/////
///// ## Overview
/////
///// The raw value is the per-side player count. ``MatchSide`` requires twice that
///// count when constructing the two sides. The cases also provide stable identities
///// and display labels for format selection.
//enum MatchPlayerQuantity: Int, Codable, CaseIterable, Identifiable {
//    /// One player per side, requiring two players in total.
//    case singles = 1
//    /// Two players per side, requiring four players in total.
//    case pairs = 2
//    /// The case itself, used as a stable identity for selection controls.
//    var id: Self { self }
//    /// The display label for this format.
//    var name: String {
//        switch self {
//        case .singles:
//            return "Singles"
//        case .pairs:
//            return "Duplas"
//        }
//    }
//}
//
///// The maximum number of sets in the match’s best-of format.
/////
///// ## Overview
/////
///// The raw value represents the best-of limit, not the number of sets required
///// to win. ``Match`` requires a majority: two wins for best-of-three or three wins
///// for best-of-five. A match can therefore finish before reaching this limit.
//enum MatchSetQuantity: Int, Codable, CaseIterable, Identifiable {
//    /// Best of three sets; the first side to win two sets wins the match.
//    case three = 3
//    /// Best of five sets; the first side to win three sets wins the match.
//    case five = 5
//    /// The case itself, used as a stable identity for selection controls.
//    var id: Self { self }
//    /// The display label for this format.
//    var name: String {
//        switch self {
//        case .three:
//            return "3 Sets"
//
//        case .five:
//            return "5 Sets"
//        }
//    }
//}
