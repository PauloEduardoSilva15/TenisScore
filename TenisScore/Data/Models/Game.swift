////
////  Games.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
//
///// A persisted game that tracks points for two sides and determines a winner.
/////
///// ## Overview
/////
///// A game owns two ``GameSidePoints`` entries and a reference to the player
///// selected to serve. A regular game requires at least four points to win; a
///// tie-break game requires at least seven. Both require a lead of two points.
/////
///// Point counts are raw integers, not the tennis display sequence 0–15–30–40.
///// The score entries identify their sides through relationships, so callers
///// should find entries by side identity rather than assume a team’s array index.
/////
///// The mutation methods only adjust this game’s points. They do not prevent
///// scoring after a win, update set totals, or advance to another game. Use
///// ``Match/incrementPoints(for:)`` and ``Match/decrementPoints(for:)`` for live
///// match scoring so those lifecycle checks and transitions are applied.
/////
///// The server is selected at initialization and does not rotate as points change.
//@Model
//final class Game {
//    /// The unique identifier for this game.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    /// The two score entries, each associated with its participating side.
//    var points: [GameSidePoints]
//    /// The player selected to serve for this game.
//    var whoServes: Player
//    /// Whether the game uses the seven-point minimum instead of the four-point minimum.
//    var isImTieBreak: Bool
//    /// Whether a side has reached the minimum winning score with a lead of at least two points.
//    var isEnd: Bool {
//        let minimumPointsToWin = isImTieBreak ? 7 : 4
//        let highestScore = points.map(\.points).max() ?? 0
//        let lowestScore = points.map(\.points).min() ?? 0
//
//        return highestScore >= minimumPointsToWin
//            && highestScore - lowestScore >= 2
//    }
//    
//    /// The side with more points, or `nil` when the scores are tied.
//    var whoIsWinning: MatchSide? {
//        if points[0].points == points[1].points {
//            return nil
//        }
//
//        if points[0].points > points[1].points {
//            return points[0].matchSide
//        } else {
//            return points[1].matchSide
//        }
//    }
//    
//    /// The winning side once ``isEnd`` is true, or `nil` while the game remains undecided.
//    var winner: MatchSide? {
//        if isEnd {
//            return whoIsWinning
//        } else {
//            return nil
//        }
//    }
//    
//    /// Creates a game with zero points for each side.
//    ///
//    /// - Parameters:
//    ///   - matchSides: The two participating sides.
//    ///   - whoServes: The initial server. If omitted, a random side and then a random
//    ///     player from that side are selected.
//    ///   - isImTieBreak: Whether to require at least seven points to win. Defaults to `false`.
//    /// - Precondition: Supply two sides. If `whoServes` is omitted, both sides must
//    ///   contain at least one player. These requirements are not validated by the initializer.
//    init(
//        matchSides: [MatchSide],
//        whoServes: Player? = nil,
//        isImTieBreak: Bool = false
//    ) {
//
//        self.points = [
//            GameSidePoints(matchSide: matchSides[0]),
//            GameSidePoints(matchSide: matchSides[1]),
//        ]
//
//        self.isImTieBreak = isImTieBreak
//
//        guard let whoServes = whoServes else {
//            self.whoServes = matchSides.randomElement()!.players
//                .randomElement()!
//            return
//        }
//
//        self.whoServes = whoServes
//    }
//    
//    /// Adds one point to the matching side.
//    ///
//    /// An unknown side leaves the score unchanged. This method does not check ``isEnd``.
//    ///
//    /// - Parameter side: The participating side to score for, matched by its identifier.
//    func incrementPoint(for side: MatchSide) {
//        for point in points {
//            if point.matchSide == side {
//                point.points += 1
//                return
//            }
//        }
//    }
//    
//    /// Adds one point to the side with the supplied identifier.
//    ///
//    /// An unknown identifier leaves the score unchanged. This method does not check ``isEnd``.
//    ///
//    /// - Parameter sideId: The identifier of the side to score for.
//    func incrementPoint(sideId: UUID) {
//        for point in points {
//            if point.matchSide.id == sideId {
//                point.points += 1
//                return
//            }
//        }
//    }
//    
//    /// Removes one point from a matching side without decreasing its score below zero.
//    ///
//    /// An unknown side leaves the score unchanged. This does not undo set or match totals.
//    ///
//    /// - Parameter side: The participating side, matched by its identifier.
//    func decrementPoint(for side: MatchSide) {
//        for point in points {
//            if point.matchSide == side && point.points >= 1 {
//                point.points -= 1
//                return
//            }
//        }
//    }
//    
//    /// Removes one point from the identified side without decreasing its score below zero.
//    ///
//    /// An unknown identifier leaves the score unchanged. This does not undo set or match totals.
//    ///
//    /// - Parameter sideId: The identifier of the side whose score should decrease.
//    func decrementPoint(sideId: UUID) {
//        for point in points {
//            if point.matchSide.id == sideId && point.points >= 1 {
//                point.points -= 1
//                return
//            }
//        }
//    }
//}
