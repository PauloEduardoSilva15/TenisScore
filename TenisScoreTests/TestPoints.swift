////
////  TestPoints.swift
////  TenisScoreTests
////
////  Created by João Duque Nardelli Wandermuren on 25/11/26.
////
//
//import Testing
//
//@testable import TenisScore
//
//@Suite("Test point, game and set systems from Match")
//@MainActor
//struct TestPoints {
//
//    static var players: [Player] {
//        [Player(name: "Nome 1"), Player(name: "Nome 2")]
//    }
//
//    @Test(
//        "Make match with wrong number of players",
//        arguments: [
//            (0, MatchPlayerQuantity.singles), (1, MatchPlayerQuantity.singles),
//            (3, MatchPlayerQuantity.singles), (4, MatchPlayerQuantity.singles),
//            (0, MatchPlayerQuantity.pairs), (1, MatchPlayerQuantity.pairs),
//            (2, MatchPlayerQuantity.pairs), (3, MatchPlayerQuantity.pairs),
//            (5, MatchPlayerQuantity.pairs),
//        ]
//    )
//    func makeMatchWithProperNumber(
//        howMany: Int,
//        playerQuantity: MatchPlayerQuantity
//    ) throws {
//        var playerList: [Player] = []
//
//        for i in 0..<howMany {
//            playerList.append(Player(name: "Nome " + String(i)))
//        }
//
//        #expect(throws: MatchSide.MatchSideError.wrongNumberOfPlayer) {
//            _ = try Match(
//                players: playerList,
//                playerQuantity: playerQuantity,
//                setQuantity: .three
//            )
//        }
//    }
//
//    @Test("Add point to a match", arguments: [1, 2, 3], [false, true])
//    func testAddingPoints(howMany: Int, useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//
//        for _ in 1...howMany {
//            try match.incrementPoints(for: side1)
//        }
//
//        let set = try #require(match.activeSet)
//        let game = try #require(set.activeGame)
//
//        #expect(
//            game.points.first { $0.matchSide.id == side1.id }?.points == howMany
//        )
//        #expect(game.whoIsWinning?.id == side1.id)
//    }
//
//    @Test("Remove points from a match", arguments: [false, true])
//    func testRemovingPoints(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//        let side2 = useTeamB ? match.teamA : match.teamB
//
//        // Add points to both
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        // Remove point from 1
//        try match.decrementPoints(for: side1)
//
//        let set = try #require(match.activeSet)
//        let game = try #require(set.activeGame)
//
//        // So now side2 should have 1 and side1 should have 0, so side2 will be winning!
//        #expect(game.points.first { $0.matchSide.id == side1.id }?.points == 0)
//        #expect(game.points.first { $0.matchSide.id == side2.id }?.points == 1)
//        #expect(game.whoIsWinning == side2)
//    }
//
//    @Test("Roll over to next game", arguments: [false, true])
//    func rollToNextGame(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//
//        let set = try #require(match.activeSet)
//        let previousGame = try #require(set.activeGame)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side1)
//
//        let nextGame = try #require(set.activeGame)
//
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 1)
//        #expect(set.gamesWon(by: side1) == 1)
//        #expect(previousGame.winner?.id == side1.id)
//        #expect(nextGame.id != previousGame.id)
//        #expect(nextGame.points.allSatisfy { $0.points == 0 })
//        #expect(match.activeSet?.id == set.id)
//    }
//
//    @Test("Don't roll over to next game on tie", arguments: [false, true])
//    func dontRollToNextGameOnTie(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//        let side2 = useTeamB ? match.teamA : match.teamB
//        let originalGame = try #require(match.activeSet?.activeGame)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//        //Make it tied
//
//        // Shouldn't roll over
//        try match.incrementPoints(for: side1)
//
//        let set = try #require(match.activeSet)
//
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
//        #expect(set.activeGame?.id == originalGame.id)
//    }
//
//    @Test("Roll over when scoring on advantage", arguments: [false, true])
//    func rollWhenScoringOnAdvantage(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//        let side2 = useTeamB ? match.teamA : match.teamB
//        let originalGame = try #require(match.activeSet?.activeGame)
//
//        let set = try #require(match.activeSet)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//        //Make it tied
//
//        // Shouldn't roll over
//        try match.incrementPoints(for: side1)
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
//        #expect(set.activeGame?.id == originalGame.id)
//
//        // then rolls over cuz 2 above
//        try match.incrementPoints(for: side1)
//
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 1)
//        #expect(set.gamesWon(by: side1) == 1)
//        #expect(set.activeGame?.id != originalGame.id)
//    }
//
//    @Test(
//        "Don't roll over when scoring against advantage",
//        arguments: [false, true]
//    )
//    func DontRollWhenScoringAgainstAdvantage(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//        let side2 = useTeamB ? match.teamA : match.teamB
//        let originalGame = try #require(match.activeSet?.activeGame)
//
//        let set = try #require(match.activeSet)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side2)
//        //Make it tied
//
//        // Shouldn't roll over
//        try match.incrementPoints(for: side1)
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
//        #expect(set.activeGame?.id == originalGame.id)
//
//        // still shouldn't roll over because tie
//        try match.incrementPoints(for: side2)
//
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 0)
//        #expect(set.activeGame?.id == originalGame.id)
//    }
//
//    @Test(
//        "Roll over to next set when a side wins 6 games",
//        arguments: [false, true]
//    )
//    func rollSetOnSixGames(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//
//        let numOfPoints = 6 * 4
//        for _ in 0..<numOfPoints {
//            try match.incrementPoints(for: side1)
//        }
//
//        #expect(match.curSetNum == 2)
//    }
//
//    @Test(
//        "At 5–5, winning one game keeps the same set active",
//        arguments: [false, true]
//    )
//    func dontRollSetOnGamesTiePlusOne(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = useTeamB ? match.teamB : match.teamA
//        let side2 = useTeamB ? match.teamA : match.teamB
//
//        let set = try #require(match.activeSet)
//        for _ in 0..<5 {
//            for _ in 0..<4 {
//                try match.incrementPoints(for: side1)
//            }
//            for _ in 0..<4 {
//                try match.incrementPoints(for: side2)
//            }
//        }
//
//        // Make sure it actually tied
//        #expect(match.curSetNum == 1)
//        #expect((set.teamAGamesWon + set.teamBGamesWon) == 10)
//
//        for _ in 0..<4 {
//            try match.incrementPoints(for: side1)
//        }
//
//        #expect(set.gamesWon(by: side1) == 6)
//        #expect(set.gamesWon(by: side2) == 5)
//        #expect(set.winner == nil)
//        #expect(match.activeSet?.id == set.id)
//        #expect(match.curSetNum == 1)
//    }
//
//    @Test(
//        "One of the side wins",
//        arguments: [
//            (0, MatchSetQuantity.three), (1, .three), (0, .five), (1, .five),
//        ],
//        [false, true]
//    )
//    func oneOfTheSideWins(scenario: (Int, MatchSetQuantity), tieBreaker: Bool)
//        throws
//    {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: scenario.1,
//            tieBreaker: tieBreaker
//        )
//
//        let winningSide = scenario.0 == 0 ? match.teamA : match.teamB
//        for _ in 1...((scenario.1.rawValue / 2 + 1) * 6 * 4) {
//            try match.incrementPoints(for: winningSide)
//        }
//
//        #expect(match.winner != nil)
//        #expect(match.winner == winningSide)
//        #expect(match.status == .completed)
//        print(match.curSetNum)
//        #expect(match.isEnd)
//    }
//
//    @Test("Active game stores the exact points for each side")
//    func returnRightNumberOfPointsOnGame() throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three
//        )
//
//        let side1 = match.teamA
//        let side2 = match.teamB
//
//        try match.incrementPoints(for: side1)
//        try match.incrementPoints(for: side1)
//
//        try match.incrementPoints(for: side2)
//
//        #expect(
//            match.activeSet?.activeGame?.points.first {
//                $0.matchSide.id == side1.id
//            }?.points == 2
//        )
//        #expect(
//            match.activeSet?.activeGame?.points.first {
//                $0.matchSide.id == side2.id
//            }?.points == 1
//        )
//    }
//
//    @Test(
//        "Without a tie break, 6–5 continues and 7–5 wins the set",
//        arguments: [false, true]
//    )
//    func advantageSetNeedsTwoGameLead(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three,
//            tieBreaker: false
//        )
//        let first = useTeamB ? match.teamB : match.teamA
//        let second = useTeamB ? match.teamA : match.teamB
//        let set = try #require(match.activeSet)
//
//        for _ in 0..<5 {
//            for _ in 0..<4 { try match.incrementPoints(for: first) }
//            for _ in 0..<4 { try match.incrementPoints(for: second) }
//        }
//        for _ in 0..<4 { try match.incrementPoints(for: first) }
//
//        #expect(set.winner == nil)
//        #expect(match.curSetNum == 1)
//        #expect(set.activeGame?.isImTieBreak == false)
//
//        for _ in 0..<4 { try match.incrementPoints(for: first) }
//
//        #expect(set.winner?.id == first.id)
//        #expect(match.curSetNum == 2)
//    }
//
//    @Test("At 6–6, a tie break decides the set 7–6", arguments: [false, true])
//    func tieBreakDecidesSet(useTeamB: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .three,
//            tieBreaker: true
//        )
//        let first = useTeamB ? match.teamB : match.teamA
//        let second = useTeamB ? match.teamA : match.teamB
//        let set = try #require(match.activeSet)
//
//        for _ in 0..<6 {
//            for _ in 0..<4 { try match.incrementPoints(for: first) }
//            for _ in 0..<4 { try match.incrementPoints(for: second) }
//        }
//
//        #expect(set.winner == nil)
//        #expect(set.activeGame?.isImTieBreak == true)
//
//        for _ in 0..<5 { try match.incrementPoints(for: second) }
//        for _ in 0..<7 { try match.incrementPoints(for: first) }
//
//        #expect(set.winner?.id == first.id)
//        #expect(match.curSetNum == 2)
//    }
//
//    @Test(
//        "Deciding set stays playable",
//        arguments: [MatchSetQuantity.three, .five],
//        [false, true]
//    )
//    func decidingSetStaysPlayable(
//        setQuantity: MatchSetQuantity,
//        tieBreaker: Bool
//    ) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: setQuantity,
//            tieBreaker: tieBreaker
//        )
//        let first = match.teamA
//        let second = match.teamB
//
//        for _ in 0..<(setQuantity.rawValue / 2) {
//            for _ in 0..<(6 * 4) {
//                try match.incrementPoints(for: first)
//            }
//            for _ in 0..<(6 * 4) {
//                try match.incrementPoints(for: second)
//            }
//        }
//
//        #expect(match.curSetNum == setQuantity.rawValue)
//        #expect(match.winner == nil)
//        #expect(match.isEnd == false)
//        #expect(match.status == .inProgress)
//
//        try match.incrementPoints(for: first)
//        #expect(
//            match.activeSet?.activeGame?.points.first {
//                $0.matchSide.id == first.id
//            }?.points == 1
//        )
//    }
//
//    @Test(
//        "Can't increment match after it has finished",
//        arguments: [MatchSetQuantity.three, .five],
//        [false, true]
//    )
//    func cantIncrementMatchAfterFinish(
//        setQuantity: MatchSetQuantity,
//        tieBreaker: Bool
//    ) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: setQuantity,
//            tieBreaker: tieBreaker
//        )
//
//        for _ in 1...((setQuantity.rawValue / 2 + 1) * 6 * 4) {
//            try match.incrementPoints(for: match.teamA)
//        }
//
//        #expect(match.winner != nil)
//        #expect(match.winner == match.teamA)
//
//        #expect(throws: Match.MatchError.matchFinished) {
//            try match.incrementPoints(for: match.teamA)
//        }
//
//    }
//
//    @Test(
//        "Can't decrement match after it has finished",
//        arguments: [MatchSetQuantity.three, .five],
//        [false, true]
//    )
//    func cantDecrementMatchAfterFinish(
//        setQuantity: MatchSetQuantity,
//        tieBreaker: Bool
//    ) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: setQuantity,
//            tieBreaker: tieBreaker
//        )
//
//        for _ in 1...((setQuantity.rawValue / 2 + 1) * 6 * 4) {
//            try match.incrementPoints(for: match.teamA)
//        }
//
//        #expect(match.winner != nil)
//        #expect(match.winner == match.teamA)
//
//        #expect(throws: Match.MatchError.matchFinished) {
//            try match.decrementPoints(for: match.teamA)
//        }
//
//    }
//
//    @Test(
//        "Best of five remains playable at 2–0 and ends at 3–0",
//        arguments: [false, true],
//        [false, true]
//    )
//    func winStraight(useTeamB: Bool, tieBreaker: Bool) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: .five,
//            tieBreaker: tieBreaker
//        )
//        let winningSide = useTeamB ? match.teamB : match.teamA
//        let losingSide = useTeamB ? match.teamA : match.teamB
//
//        for _ in 0..<(2 * 6 * 4) {
//            try match.incrementPoints(for: winningSide)
//        }
//
//        #expect(match.setsWon(by: winningSide) == 2)
//        #expect(match.setsWon(by: losingSide) == 0)
//        #expect(match.curSetNum == 3)
//        #expect(!match.isEnd)
//        #expect(match.status == .inProgress)
//        let thirdSet = try #require(match.activeSet)
//        let firstGame = try #require(thirdSet.activeGame)
//        #expect(firstGame.points.allSatisfy { $0.points == 0 })
//
//        try match.incrementPoints(for: winningSide)
//        #expect(match.activeSet?.id == thirdSet.id)
//        #expect(thirdSet.activeGame?.id == firstGame.id)
//        #expect(firstGame.points.first { $0.matchSide.id == winningSide.id }?.points == 1)
//
//        for _ in 1..<(6 * 4) {
//            try match.incrementPoints(for: winningSide)
//        }
//
//        #expect(match.setsWon(by: winningSide) == 3)
//        #expect(match.setsWon(by: losingSide) == 0)
//        #expect(match.winner?.id == winningSide.id)
//        #expect(match.isEnd)
//        #expect(match.status == .completed)
//        #expect(throws: Match.MatchError.matchFinished) {
//            try match.incrementPoints(for: winningSide)
//        }
//    }
//    @Test(
//        "Scoring reports the completed winner and number before advancing",
//        arguments: [false, true],
//        [MatchSetQuantity.three, .five]
//    )
//    func completedScoringResults(useTeamB: Bool, setQuantity: MatchSetQuantity) throws {
//        let match = try Match(
//            players: TestPoints.players,
//            playerQuantity: .singles,
//            setQuantity: setQuantity,
//            randomizePlayers: false
//        )
//        let side = useTeamB ? match.teamB : match.teamA
//        let winnerName = side.name
//        let setsNeeded = setQuantity.rawValue / 2 + 1
//        var firstGameResult: ScoringResult?
//        var firstSetResult: ScoringResult?
//
//        for setNumber in 1...setsNeeded {
//            for gameNumber in 1...6 {
//                let scoredSet = try #require(match.activeSet)
//                let scoredGame = try #require(scoredSet.activeGame)
//                for point in 1...4 {
//                    let result = try match.incrementPoints(for: side)
//                    if point < 4 {
//                        #expect(result == nil)
//                    } else if gameNumber < 6 {
//                        #expect(result == .game(winnerName: winnerName, gameNumber: gameNumber))
//                        #expect(scoredSet.activeGame?.id != scoredGame.id)
//                        if firstGameResult == nil { firstGameResult = result }
//                    } else if setNumber < setsNeeded {
//                        #expect(result == .set(winnerName: winnerName, setNumber: setNumber))
//                        #expect(match.activeSet?.id != scoredSet.id)
//                        if firstSetResult == nil { firstSetResult = result }
//                    } else {
//                        #expect(result == .match(winnerName: winnerName))
//                        #expect(match.isEnd)
//                    }
//                }
//            }
//        }
//
//        // Earlier result screens retain their values after subsequent games and sets.
//        side.name = "Updated name"
//        #expect(firstGameResult == .game(winnerName: winnerName, gameNumber: 1))
//        #expect(firstSetResult == .set(winnerName: winnerName, setNumber: 1))
//    }
//
//}
