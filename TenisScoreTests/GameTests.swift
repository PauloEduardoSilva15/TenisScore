//
//  GameTests.swift
//  TenisScore
//
//  Created by Igor Carrasco on 03/12/26.
//


import Testing
@testable import TenisScore

/// Tests for the rules that decide a regular game.
@MainActor
struct GameTests {
    /// Three points for each side, alternated.
    private let deuce: [Side] = [.a, .b, .a, .b, .a, .b]

    /// Builds a score by playing the points in order.
    private func score(after points: [Side]) -> Score {
        var score = Score()
        for side in points { score.add(side) }
        return score
    }

    /// Checks the current points and the games of the set.
    private func expect(_ score: Score, points: (Int, Int), games: (Int, Int),
                        sourceLocation: SourceLocation = #_sourceLocation) {
        #expect(score.pontoA == points.0, sourceLocation: sourceLocation)
        #expect(score.pontoB == points.1, sourceLocation: sourceLocation)
        #expect(score.gameA == games.0, sourceLocation: sourceLocation)
        #expect(score.gameB == games.1, sourceLocation: sourceLocation)
    }

    @Test func thirdPointDoesNotWin() {
        expect(score(after: [.a, .a, .a]), points: (3, 0), games: (0, 0))
    }

    @Test func fourthPointWins() {
        expect(score(after: [.a, .a, .a, .a]), points: (0, 0), games: (1, 0))
    }

    @Test func sideBCanWin() {
        expect(score(after: [.b, .b, .b, .b]), points: (0, 0), games: (0, 1))
    }

    @Test func advantageDoesNotWin() {
        expect(score(after: deuce + [.a]), points: (4, 3), games: (0, 0))
    }

    @Test func pointAfterAdvantageWins() {
        expect(score(after: deuce + [.a, .a]), points: (0, 0), games: (1, 0))
    }

    @Test func losingAdvantageReturnsToDeuce() {
        expect(score(after: deuce + [.a, .b]), points: (4, 4), games: (0, 0))
    }

    @Test func undoReopensWonGame() {
        let rules = MatchRules(bestOf: .three, usesTieBreak: true, firstServer: .a)
        var match = Match(teamA: ["A"], teamB: ["B"], rules: rules)
        for _ in 1...4 { match.addPoint(.a) }

        match.undo()

        expect(match.score, points: (3, 0), games: (0, 0))
    }
}