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
        #expect(score.pointA == points.0, sourceLocation: sourceLocation)
        #expect(score.pointB == points.1, sourceLocation: sourceLocation)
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
        let match = Match(teamA: ["A"], teamB: ["B"], rules: rules)
        let viewModel = MatchViewModel(match: match)
        for _ in 1...4 { viewModel.addPoint(.a) }

        viewModel.undo()

        expect(match.score, points: (3, 0), games: (0, 0))
        #expect(viewModel.redo() == StageResult(stage: .game(number: 1), winner: .a))
        #expect(viewModel.redo() == nil)
    }

    @Test(arguments: MatchRules.BestOf.allCases)
    func winningPointReportsTheHighestCompletedStage(bestOf: MatchRules.BestOf) {
        let rules = MatchRules(bestOf: bestOf, usesTieBreak: true, firstServer: .a)
        let viewModel = MatchViewModel(match: Match(teamA: ["A"], teamB: ["B"], rules: rules))

        for set in 1...bestOf.setsToWin {
            for game in 1...6 {
                for _ in 1...3 {
                    #expect(viewModel.addPoint(.b) == nil)
                }
                let expected: StageResult.Stage = game < 6 ? .game(number: game)
                    : (set == bestOf.setsToWin ? .match : .set(number: set))
                #expect(viewModel.addPoint(.b) == StageResult(stage: expected, winner: .b))
            }
        }
        #expect(viewModel.addPoint(.a) == nil)
    }

    @Test func tieBreakReportsTheCompletedSet() {
        let rules = MatchRules(bestOf: .three, usesTieBreak: true, firstServer: .b)
        let viewModel = MatchViewModel(match: Match(teamA: ["A"], teamB: ["B"], rules: rules))
        for _ in 1...6 {
            for _ in 1...4 { viewModel.addPoint(.a) }
            for _ in 1...4 { viewModel.addPoint(.b) }
        }
        for _ in 1...6 { #expect(viewModel.addPoint(.a) == nil) }
        #expect(viewModel.addPoint(.a) == StageResult(stage: .set(number: 1), winner: .a))
    }
}

struct SetTests {
    private func add(_ count: Int, _ side: Side, to score: inout Score) {
        for _ in 0..<count { score.add(side) }
    }

    /// Builds a score at the given games, starting from 5-5.
    private func sixAll(usesTieBreak: Bool) -> Score {
        var score = Score(usesTieBreak: usesTieBreak)
        add(20, .a, to: &score) // 5-0
        add(20, .b, to: &score) // 5-5
        add(4, .a, to: &score)  // 6-5
        add(4, .b, to: &score)  // 6-6
        return score
    }

    @Test func tieBreakNeedsSevenPoints() {
        var score = sixAll(usesTieBreak: true)
        add(6, .a, to: &score)
        #expect(score.setA == 0)
        add(1, .a, to: &score)
        #expect(score.setA == 1)
    }

    @Test func withoutTieBreakSetNeedsTwoGameLead() {
        var score = sixAll(usesTieBreak: false)
        add(4, .a, to: &score) // 7-6
        #expect(score.setA == 0)
        add(4, .a, to: &score) // 8-6
        #expect(score.setA == 1)
    }
}

//struct MatchEndTests {
//    let container: ModelContainer
//
//    init() throws {
//        container = try ModelContainer(
//            for: Match.self,
//            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
//        )
//    }
//
//    private func makeViewModel(_ bestOf: MatchRules.BestOf) -> MatchViewModel {
//        let match = Match(
//            teamA: ["Ana"], teamB: ["Bia"],
//            rules: MatchRules(bestOf: bestOf, usesTieBreak: true, firstServer: .a)
//        )
//        container.mainContext.insert(match)
//        return MatchViewModel(match: match)
//    }
//
//    /// A set won to love takes 24 points (6 games of 4).
//    private func winSets(_ count: Int, for side: Side, in viewModel: MatchViewModel) {
//        for _ in 0..<(count * 24) { viewModel.addPoint(side) }
//    }
//
//    @Test(arguments: MatchRules.BestOf.allCases)
//    func endsOnlyAtRequiredSets(bestOf: MatchRules.BestOf) {
//        let viewModel = makeViewModel(bestOf)
//
//        winSets(bestOf.setsToWin - 1, for: .b, in: viewModel)
//        #expect(!viewModel.isFinished)
//
//        winSets(1, for: .b, in: viewModel)
//        #expect(viewModel.winner == .b)
//    }
//
//    @Test func ignoresPointsAfterTheEnd() {
//        let viewModel = makeViewModel(.three)
//        winSets(2, for: .a, in: viewModel)
//
//        viewModel.addPoint(.b)
//
//        #expect(viewModel.match.history.points.count == 48)
//    }
//
//    @Test func undoReopensTheMatch() {
//        let viewModel = makeViewModel(.three)
//        winSets(2, for: .a, in: viewModel)
//
//        viewModel.undo()
//
//        #expect(!viewModel.isFinished)
//    }
//}
