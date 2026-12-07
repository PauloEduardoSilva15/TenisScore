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

    private func reachDeuce(in game: MatchViewModel) {
        for _ in 0..<4 {
            game.addPoint(.a)
            game.addPoint(.b)
        }
    }

    @Test("Roll over to next game", arguments: [false, true])
    func rollToNextGame(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        #expect(play(4, for: side, in: game) == StageResult(stage: .game(number: 1), winner: side))
        #expect(game.match.curGameNum == 2)
        #expect(game.games(for: side) == 1)
        #expect(game.games(for: side.opponent) == 0)
        #expect(game.points(for: .a) == 0)
        #expect(game.points(for: .b) == 0)
        #expect(game.sets(for: side) == 0)
    }

    @Test("Don't roll over to next game on tie", arguments: [false, true])
    func dontRollToNextGameOnTie(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        reachDeuce(in: game)
        #expect(game.addPoint(side) == nil)
        #expect(game.points(for: side) == 5)
        #expect(game.points(for: side.opponent) == 4)
        #expect(game.match.curGameNum == 1)
    }

    @Test("Roll over when scoring on advantage", arguments: [false, true])
    func rollWhenScoringOnAdvantage(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        reachDeuce(in: game)
        #expect(game.addPoint(side) == nil)
        #expect(game.addPoint(side) == StageResult(stage: .game(number: 1), winner: side))
        #expect(game.games(for: side) == 1)
        #expect(game.match.curGameNum == 2)
    }

    @Test("Don't roll over when scoring against advantage", arguments: [false, true])
    func DontRollWhenScoringAgainstAdvantage(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        reachDeuce(in: game)
        #expect(game.addPoint(side) == nil)
        #expect(game.addPoint(side.opponent) == nil)
        #expect(game.points(for: .a) == 5)
        #expect(game.points(for: .b) == 5)
        #expect(game.match.curGameNum == 1)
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
