//
//  Match.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 23/11/26.
//

import Foundation
import SwiftData

/// Model that stores everything about the whole match
@Model
class Match {

    /// The unique identificator for this match
    @Attribute(.unique)
    var id: UUID = UUID()

    /// Current status of this match, such as `inProgress` or `completed`
    var status: MatchStatus

    /// If the current match uses the tie breaker system
    var tieBreaker: Bool

    /// When the current game has been started
    var date: Date

    /// Quantity of players per side
    var playerQuantity: MatchPlayerQuantity

    /// Quantity of sets in this match, options are `.three` or `.five`
    var setQuantity: MatchSetQuantity

    /// Team A
    var teamA: MatchSide

    /// Team B
    var teamB: MatchSide

    /// What is the active set at the moment
    var activeSet: MatchSet?

    /// How many sets team A won
    private(set) var teamASetsWon: Int = 0

    /// How many sets team B won
    private(set) var teamBSetsWon: Int = 0

    /// Completed sets won by each side.
    var setsPerTeam: [MatchSide: Int] {
        [teamA: teamASetsWon, teamB: teamBSetsWon]
    }

    /// Number of current set
    var curSetNum: Int {

        return teamASetsWon + teamBSetsWon + 1
    }

    /// Checks if this match has ended
    var isEnd: Bool {
        winner != nil
    }

    /// Show who is winning this match by number of sets
    var whoIsWinning: MatchSide {

        // dont care if it is equal
        return setsPerTeam[teamA] ?? 0 > setsPerTeam[teamB] ?? 0 ? teamA : teamB

    }

    /// If someone won this match, set it to the winning side
    var winner: MatchSide? {
        let setsNeeded = setQuantity.rawValue / 2 + 1

        return setsPerTeam.first {
            $0.value >= setsNeeded
        }?.key
    }

    /// Initiates a new match, ready to play
    init(
        players: [Player],
        playerQuantity: MatchPlayerQuantity,
        setQuantity: MatchSetQuantity,
        tieBreaker: Bool = true,
        randomizePlayers: Bool = true,
        teamNames: [String] = ["Team 1", "Team 2"]
    ) throws {
        self.status = .inProgress
        self.tieBreaker = tieBreaker
        self.date = Date()
        self.playerQuantity = playerQuantity
        self.setQuantity = setQuantity

        let sides = try MatchSide.makeSides(
            teamNames: teamNames,
            players: players,
            playerQuantity: playerQuantity,
            randomizePlayers: randomizePlayers
        )

        self.teamA = sides[0]
        self.teamB = sides[1]
        self.activeSet = MatchSet(matchSides: sides, useTieBreaker: tieBreaker)
    }

    /// Number of completed sets won by a side.
    func setsWon(by side: MatchSide) -> Int {
        return setsPerTeam[side] ?? 0
    }

    /// Internal function to start a new set on this match
    private func startNextSet() {
        activeSet = MatchSet(
            matchSides: [teamA, teamB],
            useTieBreaker: tieBreaker
        )
    }

    /// Internal function to start the next game on this match
    private func startNextGame(in set: MatchSet) {
        do {
            try set.startNextGame()
        } catch {
            print(error.localizedDescription)
        }
    }

    private func activeSetAndGame() throws -> (MatchSet, Game) {
        guard status == .inProgress, winner == nil,
            let set = activeSet, !set.isEnd,
            let game = set.activeGame, !game.isEnd
        else { throw MatchError.matchFinished }
        return (set, game)
    }

    /// Increment points for a side, checking to start next set or game
    @discardableResult
    func incrementPoints(for side: MatchSide) throws -> ScoringResult? {
        let (set, game) = try activeSetAndGame()
        let gameNumber = set.curGameNum
        let setNumber = curSetNum
        game.incrementPoint(for: side)

        guard let gameWinner = game.winner else { return nil }

        set.recordCompletedGame()
        if let setWinner = set.winner {
            if setWinner.id == teamA.id {
                teamASetsWon += 1
            } else {
                teamBSetsWon += 1
            }
            if let matchWinner = winner {
                status = .completed
                return .match(winnerName: matchWinner.name)
            } else {
                startNextSet()
                return .set(winnerName: setWinner.name, setNumber: setNumber)
            }
        } else {
            startNextGame(in: set)
            return .game(winnerName: gameWinner.name, gameNumber: gameNumber)
        }
    }

    /// Decrement points for a side on the current game.
    func decrementPoints(for side: MatchSide) throws {
        let (_, game) = try activeSetAndGame()
        game.decrementPoint(for: side)
    }
}

extension Match {
    /// Errors for Match
    enum MatchError: String, Error {
        case matchFinished = "Match has already finished"
    }
}

/// The status of the match
enum MatchStatus: String, Codable {
    /// When the match is in progress
    case inProgress

    /// When the match has been completed
    case completed
}

/// Quantity of players per side of match
enum MatchPlayerQuantity: Int, Codable, CaseIterable, Identifiable {
    /// Single player per side
    case singles = 1

    /// Two players per side
    case pairs = 2

    /// To conform to Identifiable protocol
    var id: Self { self }

    /// The whole name for this quantity of players per side
    var name: String {
        switch self {
        case .singles:
            return "Singles"
        case .pairs:
            return "Duplas"
        }
    }
}

/// Quantity of sets per match, bo3 or bo5
enum MatchSetQuantity: Int, Codable, CaseIterable, Identifiable {
    /// Best of three sets
    case three = 3

    /// Best of five sets
    case five = 5

    /// To conform to Identifiable protocol
    var id: Self { self }

    /// Whole english name for the quantity of sets
    var name: String {
        switch self {
        case .three:
            return "3 Sets"

        case .five:
            return "5 Sets"
        }
    }
}
