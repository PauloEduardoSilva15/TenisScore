////
////  Game.swift
////  TenisScoreTests
////
////  Created by Paulo Eduardo Barbosa da Silva on 25/11/26.
////
//
//import Testing
//@testable import TenisScore
//
//@MainActor
//struct TestGame {
//    enum PointLookup: CaseIterable {
//        case side
//        case id
//    }
//
//    private func makeGame(tieBreak: Bool = false) throws -> Game {
//        let sides = try MatchSide.makeSides(
//            teamNames: ["Jorges", "Engenheiros"],
//            players: [Player(name: "Jorge"), Player(name: "Ana")],
//            playerQuantity: .singles,
//            randomizePlayers: false
//        )
//        return Game(matchSides: sides, isImTieBreak: tieBreak)
//    }
//
//    @Test("A new game has zero points and no winner", arguments: [false, true])
//    func gameIsNotEndedAtCreation(tieBreak: Bool) throws {
//        let game = try makeGame(tieBreak: tieBreak)
//
//        #expect(game.points.count == 2)
//        #expect(game.points.allSatisfy { $0.points == 0 })
//        #expect(!game.isEnd)
//        #expect(game.winner == nil)
//    }
//
//    @Test(
//        "Regular game and tie-break winning boundaries",
//        arguments: [
//            (false, 3, 0, false), (false, 4, 0, true),
//            (false, 4, 2, true), (false, 4, 3, false),
//            (false, 5, 5, false), (false, 6, 5, false),
//            (false, 7, 5, true),
//            (true, 6, 0, false), (true, 7, 0, true),
//            (true, 7, 5, true), (true, 7, 6, false),
//            (true, 8, 8, false), (true, 9, 8, false),
//            (true, 10, 8, true),
//        ],
//        [0, 1]
//    )
//    func gameWinningBoundaries(
//        scenario: (Bool, Int, Int, Bool),
//        leadingIndex: Int
//    ) throws {
//        let (tieBreak, leadingScore, trailingScore, shouldEnd) = scenario
//        let game = try makeGame(tieBreak: tieBreak)
//        let leading = game.points[leadingIndex]
//        let trailing = game.points[1 - leadingIndex]
//        leading.points = leadingScore
//        trailing.points = trailingScore
//
//        #expect(game.isEnd == shouldEnd)
//        if shouldEnd {
//            #expect(game.winner?.id == leading.matchSide.id)
//        } else {
//            #expect(game.winner == nil)
//        }
//    }
//
//    @Test("The side with more points leads", arguments: [0, 1], [(1, 0), (5, 4)])
//    func testWhoIsWinning(leadingIndex: Int, scores: (Int, Int)) throws {
//        let game = try makeGame()
//        let leading = game.points[leadingIndex]
//        game.points[leadingIndex].points = scores.0
//        game.points[1 - leadingIndex].points = scores.1
//
//        #expect(game.whoIsWinning?.id == leading.matchSide.id)
//        #expect(game.winner == nil)
//    }
//
//    @Test("Increment changes only the selected side", arguments: PointLookup.allCases, [0, 1])
//    func testIncrement(lookup: PointLookup, sideIndex: Int) throws {
//        let game = try makeGame()
//        let selected = game.points[sideIndex]
//        let opponent = game.points[1 - sideIndex]
//        selected.points = 1
//        opponent.points = 2
//
//        switch lookup {
//        case .side:
//            game.incrementPoint(for: selected.matchSide)
//        case .id:
//            game.incrementPoint(sideId: selected.matchSide.id)
//        }
//
//        #expect(selected.points == 2)
//        #expect(opponent.points == 2)
//    }
//
//    @Test(
//        "Decrement removes one point and stops at zero",
//        arguments: PointLookup.allCases,
//        [(0, 0), (0, 1), (1, 0), (1, 1), (0, 3), (1, 3)]
//    )
//    func testDecrement(lookup: PointLookup, scenario: (Int, Int)) throws {
//        let (sideIndex, initialPoints) = scenario
//        let game = try makeGame()
//        let selected = game.points[sideIndex]
//        let opponent = game.points[1 - sideIndex]
//        selected.points = initialPoints
//        opponent.points = 2
//
//        switch lookup {
//        case .side:
//            game.decrementPoint(for: selected.matchSide)
//        case .id:
//            game.decrementPoint(sideId: selected.matchSide.id)
//        }
//
//        #expect(selected.points == max(0, initialPoints - 1))
//        #expect(opponent.points == 2)
//    }
//}
