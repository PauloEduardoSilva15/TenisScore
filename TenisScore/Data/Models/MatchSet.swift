////
////  MatchSet.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
//
///// A persisted set that counts completed games and manages the active game.
/////
///// ## Overview
/////
///// A set stores explicit references to both sides, separate game-win counters,
///// and one ``activeGame`` reference. ``recordCompletedGame()`` counts a finished
///// game once using its identifier. ``startNextGame()`` records that result and
///// replaces the active game if the set is still playable.
/////
///// A side normally wins with at least six games and a two-game lead. When
///// ``usesTieBreaker`` is enabled, a 6–6 score starts a tie-break game, whose winner
///// wins the set 7–6. Without a tie-break, play continues until a side leads by two.
///// ``whoIsWinning`` describes the current leader; ``winner`` remains `nil` until
///// these winning conditions are met.
/////
///// Completed-game totals are stored as counters, not an ordered game history.
///// Use ``Match`` to coordinate set completion and advancement within a match.
//@Model
//final class MatchSet {
//    /// The unique identifier for this set.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    
//    /// The first participating side, independent of relationship-array ordering.
//    private(set) var teamA: MatchSide
//    
//    /// The second participating side, independent of relationship-array ordering.
//    private(set) var teamB: MatchSide
//    
//    /// The number of completed games credited to the first side.
//    private(set) var teamAGamesWon: Int = 0
//    
//    /// The number of completed games credited to the second side.
//    private(set) var teamBGamesWon: Int = 0
//    
//    /// The most recently counted game identifier, used to prevent duplicate credit.
//    private var lastCountedGameID: UUID?
//    
//    /// The current game; it remains the final game when this set ends.
//    var activeGame: Game?
//    
//    /// Whether a tie-break game decides the set at 6–6.
//    var usesTieBreaker: Bool
//    
//    /// Whether the set has a winner under its configured scoring rules.
//    var isEnd: Bool { winner != nil }
//    
//    /// Completed-game totals keyed by side, despite the property’s use of the word “points.”
//    var pointsPerSide: [MatchSide: Int] {
//        [teamA: teamAGamesWon, teamB: teamBGamesWon]
//    }
//    
//    /// The side that has won the set, or `nil` while play must continue.
//    ///
//    /// Winning requires at least six games and a two-game lead, or a 7–6 score
//    /// when tie-breaks are enabled.
//    var winner: MatchSide? {
//        if teamAGamesWon >= 6 && teamAGamesWon - teamBGamesWon >= 2 {
//            return teamA
//        }
//        if teamBGamesWon >= 6 && teamBGamesWon - teamAGamesWon >= 2 {
//            return teamB
//        }
//        if usesTieBreaker {
//            if teamAGamesWon == 7 && teamBGamesWon == 6 { return teamA }
//            if teamBGamesWon == 7 && teamAGamesWon == 6 { return teamB }
//        }
//        return nil
//    }
//    
//    /// The side leading in completed games, or `nil` when the totals are tied.
//    var whoIsWinning: MatchSide? {
//        if teamAGamesWon == teamBGamesWon { return nil }
//        return teamAGamesWon > teamBGamesWon ? teamA : teamB
//    }
//    
//    /// The number of recorded games plus one.
//    ///
//    /// During play, this is the active game’s one-based number. After the final game
//    /// is recorded, it is one greater than the number of games actually played.
//    var curGameNum: Int {
//        teamAGamesWon + teamBGamesWon + 1
//    }
//
//    /// Creates a set with zero game wins and an initial regular game.
//    ///
//    /// - Parameters:
//    ///   - matchSides: The two participating sides in first-side, second-side order.
//    ///   - useTieBreaker: Whether to start a tie-break game at 6–6.
//    ///   - whoServes: The first game’s server, or `nil` to let ``Game`` select one randomly.
//    /// - Precondition: Supply two sides with players suitable for creating a ``Game``.
//    init(matchSides: [MatchSide], useTieBreaker: Bool, whoServes: Player? = nil)
//    {
//        self.teamA = matchSides[0]
//        self.teamB = matchSides[1]
//        self.usesTieBreaker = useTieBreaker
//        self.activeGame = Game(matchSides: matchSides, whoServes: whoServes)
//    }
//    
//    /// Returns the number of completed games credited to a side.
//    ///
//    /// - Parameter side: The side to look up by identifier.
//    /// - Returns: Its recorded game wins, or zero if the side does not belong to this set.
//    func gamesWon(by side: MatchSide) -> Int {
//        if side.id == teamA.id { return teamAGamesWon }
//        if side.id == teamB.id { return teamBGamesWon }
//        return 0
//    }
//    
//    /// Credits the active game’s winner once.
//    ///
//    /// This does nothing if the game is absent, unfinished, already counted, or won
//    /// by a side outside the set. It updates the appropriate counter and remembers
//    /// the game identifier without replacing ``activeGame``.
//    func recordCompletedGame() {
//        guard let game = activeGame,
//            game.id != lastCountedGameID,
//            let winningSide = game.winner
//        else { return }
//
//        if winningSide.id == teamA.id {
//            teamAGamesWon += 1
//        } else if winningSide.id == teamB.id {
//            teamBGamesWon += 1
//        } else {
//            return
//        }
//        lastCountedGameID = game.id
//    }
//    
//    /// Records the finished game and starts another if the set has no winner.
//    ///
//    /// The new game starts at zero and uses tie-break rules only at 6–6 when enabled.
//    /// Its server is selected randomly by ``Game``; this method does not implement
//    /// service rotation.
//    ///
//    /// - Throws: ``MatchSetError/currentGameNotFinished`` if the active game is missing
//    ///   or unfinished, or ``MatchSetError/setAlreadyFinished`` if recording the result
//    ///   leaves the set with a winner. In the latter case, the final game is counted
//    ///   and retained as ``activeGame``.
//    func startNextGame() throws {
//        guard let currentGame = activeGame, currentGame.isEnd else {
//            throw MatchSetError.currentGameNotFinished
//        }
//
//        recordCompletedGame()
//        guard winner == nil else {
//            throw MatchSetError.setAlreadyFinished
//        }
//
//        let isTieBreak =
//            usesTieBreaker && teamAGamesWon == 6 && teamBGamesWon == 6
//        activeGame = Game(matchSides: [teamA, teamB], isImTieBreak: isTieBreak)
//    }
//}
//
//extension MatchSet {
//    
//    /// An error that prevents starting the next game in a set.
//    enum MatchSetError: String, Error {
//        
//        /// The active game is missing or has not yet produced a winner.
//        case currentGameNotFinished = "The current game has not finished yet!"
//        
//        /// The set already has a winner after the completed game is recorded.
//        case setAlreadyFinished = "The set has already finished!"
//    }
//}
