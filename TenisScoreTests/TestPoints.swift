//
//  TestPoints.swift
//  TenisScoreTests
//
//  Created by João Duque Nardelli Wandermuren on 25/11/26.
//

import Testing

@testable import TenisScore

@Suite("Test point, game and set systems from Match")
@MainActor
struct TestPoints {

    static var players: [Player] { [Player(name: "Nome 1"), Player(name: "Nome 2")] }

    @Test(
        "Make match with wrong number of players",
        arguments: [
            (1, MatchPlayerQuantity.singles), (3, MatchPlayerQuantity.singles),
            (1, MatchPlayerQuantity.pairs), (3, MatchPlayerQuantity.pairs),
        ]
    )
    func makeMatchWithProperNumber(
        howMany: Int,
        playerQuantity: MatchPlayerQuantity
    ) throws {
        var playerList: [Player] = []

        for i in 1...howMany {
            playerList.append(Player(name: "Nome " + String(i)))
        }

        #expect(throws: MatchSide.MatchSideError.wrongNumberOfPlayer) {
            _ = try Match(
                players: playerList,
                playerQuantity: playerQuantity,
                setQuantity: .three
            )
        }
    }

    @Test("Add point to a match", arguments: [1, 2, 3])
    func testAddingPoints(howMany: Int) throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA

        for _ in 1...howMany {
            try match.incrementPoints(for: side1)
        }

        let set = try #require(match.activeSet)
        let game = try #require(set.activeGame)

        #expect(
            game.points.first { $0.matchSide.id == side1.id }?.points == howMany
        )
        #expect(game.whoIsWinning.name == side1.name)
    }

    @Test("Remove points from a match")
    func testRemovingPoints() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        // Add points to both
        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        // Remove point from 1
        try match.decrementPoints(for: side1)

        let set = try #require(match.activeSet)
        let game = try #require(set.activeGame)

        // So now side2 should have 1 and side1 should have 0, so side2 will be winning!
        #expect(game.points.first { $0.matchSide.id == side1.id }?.points == 0)
        #expect(game.points.first { $0.matchSide.id == side2.id }?.points == 1)
        #expect(game.whoIsWinning == side2)
    }

    @Test("Roll over to next game")
    func rollToNextGame() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side1)

        let set = try #require(match.activeSet)

        #expect((set.teamAGamesWon + set.teamBGamesWon) == 1)
    }

    @Test("Don't roll over to next game on tie")
    func dontRollToNextGameOnTie() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)
        //Make it tied

        // Shouldn't roll over
        try match.incrementPoints(for: side1)

        let set = try #require(match.activeSet)

        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
    }

    @Test("Roll over when scoring on advantage")
    func rollWhenScoringOnAdvantage() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        let set = try #require(match.activeSet)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)
        //Make it tied

        // Shouldn't roll over
        try match.incrementPoints(for: side1)
        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)

        // then rolls over cuz 2 above
        try match.incrementPoints(for: side1)

        #expect((set.teamAGamesWon + set.teamBGamesWon) == 1)
    }

    @Test("Don't roll over when scoring against advantage")
    func DontRollWhenScoringAgainstAdvantage() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        let set = try #require(match.activeSet)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side2)
        //Make it tied

        // Shouldn't roll over
        try match.incrementPoints(for: side1)
        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)

        // still shouldn't roll over because tie
        try match.incrementPoints(for: side2)

        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
    }

    @Test("Roll over to next set when a side wins 6 games")
    func rollSetOnSixGames() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA


        let numOfPoints = 6 * 4
        for _ in 0..<numOfPoints {
            try match.incrementPoints(for: side1)
        }

        #expect(match.curSetNum == 2)
    }

    @Test(
        "Don't roll over to next set when both sides wins 5 games and one scores"
    )
    func dontRollSetOnGamesTiePlusOne() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        let set = try #require(match.activeSet)
        for _ in 0..<5 {
            for _ in 0..<4 {
                try match.incrementPoints(for: side1)
            }
            for _ in 0..<4 {
                try match.incrementPoints(for: side2)
            }
        }

        // Make sure it actually tied
        #expect(match.curSetNum == 1)
        #expect((set.teamAGamesWon + set.teamBGamesWon) == 10)

        for _ in 0..<4 {
            try match.incrementPoints(for: side1)
        }

        #expect(set.gamesWon(by: side1) == 6)
        #expect(set.gamesWon(by: side2) == 5)
        #expect(set.winner == nil)
        #expect(match.activeSet?.id == set.id)
        #expect(match.curSetNum == 1)
    }

    @Test("One of the side wins", arguments: [0, 1])
    func oneOfTheSideWins(side: Int) throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let winningSide = side == 0 ? match.teamA : match.teamB
        for _ in 1...(2 * 6 * 4) {
            try match.incrementPoints(for: winningSide)
        }

        #expect(match.winner != nil)
        #expect(match.winner == winningSide)
    }

    @Test("Return right number of points of game on match model")
    func returnRightNumberOfPointsOnGame() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        let side1 = match.teamA
        let side2 = match.teamB

        try match.incrementPoints(for: side1)
        try match.incrementPoints(for: side1)

        try match.incrementPoints(for: side2)

        #expect(match.activeSet?.activeGame?.points.first { $0.matchSide.id == side1.id }?.points == 2)
        #expect(match.activeSet?.activeGame?.points.first { $0.matchSide.id == side2.id }?.points == 1)
    }

    @Test("Without a tie break, 6–5 continues and 7–5 wins the set")
    func advantageSetNeedsTwoGameLead() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three,
            tieBreaker: false
        )
        let first = match.teamA
        let second = match.teamB
        let set = try #require(match.activeSet)

        for _ in 0..<5 {
            for _ in 0..<4 { try match.incrementPoints(for: first) }
            for _ in 0..<4 { try match.incrementPoints(for: second) }
        }
        for _ in 0..<4 { try match.incrementPoints(for: first) }

        #expect(set.winner == nil)
        #expect(match.curSetNum == 1)
        #expect(set.activeGame?.isImTieBreak == false)

        for _ in 0..<4 { try match.incrementPoints(for: first) }

        #expect(set.winner?.id == first.id)
        #expect(match.curSetNum == 2)
    }

    @Test("At 6–6, a tie break decides the set 7–6")
    func tieBreakDecidesSet() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three,
            tieBreaker: true
        )
        let first = match.teamA
        let second = match.teamB
        let set = try #require(match.activeSet)

        for _ in 0..<6 {
            for _ in 0..<4 { try match.incrementPoints(for: first) }
            for _ in 0..<4 { try match.incrementPoints(for: second) }
        }

        #expect(set.winner == nil)
        #expect(set.activeGame?.isImTieBreak == true)

        for _ in 0..<5 { try match.incrementPoints(for: second) }
        for _ in 0..<7 { try match.incrementPoints(for: first) }

        #expect(set.winner?.id == first.id)
        #expect(match.curSetNum == 2)
    }

    @Test("Deciding set stays playable")
    func decidingSetStaysPlayable() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three,
            tieBreaker: true
        )
        let first = match.teamA
        let second = match.teamB

        for _ in 0..<(6 * 4) {
            try match.incrementPoints(for: first)
        }

        for _ in 0..<(6 * 4) {
            try match.incrementPoints(for: second)
        }

        try match.incrementPoints(for: first)

        #expect(match.curSetNum == 3)
        #expect(match.isEnd == false)
        #expect(match.status == .inProgress)
        #expect(match.activeSet?.activeGame?.points.first { $0.matchSide.id == first.id }?.points == 1)
    }

    @Test("Can't increment match after it has finished")
    func cantIncrementMatchAfterFinish() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        for _ in 1...(2 * 6 * 4) {
            try match.incrementPoints(for: match.teamA)
        }

        #expect(match.winner != nil)
        #expect(match.winner == match.teamA)

        #expect(throws: Match.MatchError.matchFinished) {
            try match.incrementPoints(for: match.teamA)
        }

    }

    @Test("Can't decrement match after it has finished")
    func cantDecrementMatchAfterFinish() throws {
        let match = try Match(
            players: TestPoints.players,
            playerQuantity: .singles,
            setQuantity: .three
        )

        for _ in 1...(2 * 6 * 4) {
            try match.incrementPoints(for: match.teamA)
        }

        #expect(match.winner != nil)
        #expect(match.winner == match.teamA)

        #expect(throws: Match.MatchError.matchFinished) {
            try match.decrementPoints(for: match.teamA)
        }

    }
}
