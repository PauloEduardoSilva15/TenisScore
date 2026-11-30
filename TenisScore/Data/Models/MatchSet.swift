//
//  MatchSet.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 23/11/26.
//

import Foundation
import SwiftData

/// Model representing one set in a match
@Model
class MatchSet {
    @Attribute(.unique)
    var id: UUID = UUID()

    /// Team A
    private(set) var teamA: MatchSide
    
    /// Team B
    private(set) var teamB: MatchSide

    /// How many games team A won
    private(set) var teamAGamesWon: Int = 0
    
    /// How many games team B won
    private(set) var teamBGamesWon: Int = 0
    
    /// ID of the last game that was counted
    private var lastCountedGameID: UUID?

    /// Active game
    var activeGame: Game?
    
    /// If we are using tiebreaker
    var usesTieBreaker: Bool

    /// If this set has ended
    var isEnd: Bool { winner != nil }

    /// Completed games won by each side.
    var pointsPerSide: [MatchSide: Int] {
        [teamA: teamAGamesWon, teamB: teamBGamesWon]
    }

    /// Returns nil until a side wins the set.
    var winner: MatchSide? {
        if teamAGamesWon >= 6 && teamAGamesWon - teamBGamesWon >= 2 {
            return teamA
        }
        if teamBGamesWon >= 6 && teamBGamesWon - teamAGamesWon >= 2 {
            return teamB
        }
        if usesTieBreaker {
            if teamAGamesWon == 7 && teamBGamesWon == 6 { return teamA }
            if teamBGamesWon == 7 && teamAGamesWon == 6 { return teamB }
        }
        return nil
    }

    /// Side leading in completed games, or nil when tied.
    var whoIsWinning: MatchSide? {
        if teamAGamesWon == teamBGamesWon { return nil }
        return teamAGamesWon > teamBGamesWon ? teamA : teamB
    }
    
    /// Number of current game
    var curGameNum: Int {
        teamAGamesWon + teamBGamesWon + 1
    }


    init(matchSides: [MatchSide], useTieBreaker: Bool, whoServes: Player? = nil) {
        self.teamA = matchSides[0]
        self.teamB = matchSides[1]
        self.usesTieBreaker = useTieBreaker
        self.activeGame = Game(matchSides: matchSides, whoServes: whoServes)
    }

    /// How many games has won by side
    func gamesWon(by side: MatchSide) -> Int {
        if side.id == teamA.id { return teamAGamesWon }
        if side.id == teamB.id { return teamBGamesWon }
        return 0
    }

    /// Counts a finished game once, before checking the set winner.
    func recordCompletedGame() {
        guard let game = activeGame,
              game.id != lastCountedGameID,
              let winningSide = game.winner else { return }

        if winningSide.id == teamA.id {
            teamAGamesWon += 1
        } else if winningSide.id == teamB.id {
            teamBGamesWon += 1
        } else {
            return
        }
        lastCountedGameID = game.id
    }

    /// Start next game
    func startNextGame() throws {
        guard let currentGame = activeGame, currentGame.isEnd else {
            throw MatchSetError.currentGameNotFinished
        }

        recordCompletedGame()
        guard winner == nil else {
            throw MatchSetError.setAlreadyFinished
        }

        let isTieBreak = usesTieBreaker && teamAGamesWon == 6 && teamBGamesWon == 6
        activeGame = Game(matchSides: [teamA, teamB], isImTieBreak: isTieBreak)
    }
}

/// Errors for MatchSet
extension MatchSet {
    enum MatchSetError: String, Error {
        case currentGameNotFinished = "The current game has not finished yet!"
        case setAlreadyFinished = "The set has already finished!"
    }
}
