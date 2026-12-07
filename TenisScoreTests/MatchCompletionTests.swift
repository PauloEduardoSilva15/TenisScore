import SwiftData
import Testing
@testable import TenisScore

@Suite("Match completion and stage results")
@MainActor
struct MatchCompletionTests {
    @Test func cancelledMatchStaysClosedAfterReload() throws {
        let container = try ModelContainer(for: Match.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        let repository = MatchRepository(context: container.mainContext)
        let game = makeMatch()
        try repository.save(game.match)
        game.addPoint(.a)
        game.addPoint(.b)
        game.undo()
        try game.cancel(using: repository)

        let reader = MatchRepository(context: ModelContext(container))
        let saved = try #require(try reader.fetch(by: game.match.id))
        let reopened = MatchViewModel(match: saved)
        #expect(saved.isCancelled)
        #expect(reopened.isFinished)
        #expect(reopened.winner == nil)
        #expect(reopened.addPoint(.b) == nil)
        #expect(saved.history.points == [.a])
        reopened.undo()
        #expect(saved.history.points == [.a])
        #expect(reopened.redo() == nil)
        #expect(saved.history.points == [.a])
    }

    @Test func cancellationSaveFailureLeavesMatchPlayable() throws {
        enum SaveError: Error { case failed }
        final class FailingRepository: MatchRepository {
            override func save(_ match: Match) throws { throw SaveError.failed }
        }
        let container = try ModelContainer(for: Match.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        let game = makeMatch()
        game.addPoint(.a)
        #expect(throws: SaveError.failed) {
            try game.cancel(using: FailingRepository(context: container.mainContext))
        }
        #expect(!game.match.isCancelled)
        game.addPoint(.b)
        #expect(game.match.history.points == [.a, .b])
    }

    @Test("One of the sides wins",
          arguments: [(0, MatchRules.BestOf.three), (1, .three), (0, .five), (1, .five)], [false, true])
    func oneOfTheSideWins(scenario: (Int, MatchRules.BestOf), tieBreaker: Bool) {
        let (team, bestOf) = scenario
        let side: Side = team == 0 ? .a : .b
        let game = makeMatch(bestOf: bestOf, tieBreaker: tieBreaker)
        let setsNeeded = bestOf == .three ? 2 : 3
        #expect(play(setsNeeded * 24, for: side, in: game) == StageResult(stage: .match, winner: side))
        #expect(game.winner == side)
        #expect(game.isFinished)
    }

    @Test("Deciding set stays playable", arguments: MatchRules.BestOf.allCases, [false, true])
    func decidingSetStaysPlayable(setQuantity: MatchRules.BestOf, tieBreaker: Bool) {
        let game = makeMatch(bestOf: setQuantity, tieBreaker: tieBreaker)
        let setsEach = setQuantity.rawValue / 2
        for _ in 0..<setsEach {
            play(24, for: .a, in: game)
            play(24, for: .b, in: game)
        }
        #expect(game.sets(for: .a) == setsEach)
        #expect(game.sets(for: .b) == setsEach)
        #expect(game.winner == nil)
        #expect(!game.isFinished)
        #expect(game.addPoint(.a) == nil)
        #expect(game.points(for: .a) == 1)
    }

    @Test("Scoring after match completion leaves the history unchanged",
          arguments: MatchRules.BestOf.allCases, [false, true])
    func cantIncrementMatchAfterFinish(setQuantity: MatchRules.BestOf, tieBreaker: Bool) {
        let game = makeMatch(bestOf: setQuantity, tieBreaker: tieBreaker)
        play(setQuantity.setsToWin * 24, for: .a, in: game)
        let history = game.match.history.points
        #expect(game.isFinished)
        #expect(game.addPoint(.a) == nil)
        #expect(game.match.history.points == history)
        #expect(game.winner == .a)
    }

    @Test("Undoing the final point reopens the match and redo finishes it again",
          arguments: MatchRules.BestOf.allCases, [false, true])
    func cantDecrementMatchAfterFinish(setQuantity: MatchRules.BestOf, tieBreaker: Bool) {
        let game = makeMatch(bestOf: setQuantity, tieBreaker: tieBreaker)
        play(setQuantity.setsToWin * 24, for: .a, in: game)
        let history = game.match.history.points
        #expect(game.winner == .a)
        game.undo()
        #expect(!game.isFinished)
        #expect(game.match.history.points == Array(history.dropLast()))
        #expect(game.sets(for: .a) == setQuantity.setsToWin - 1)
        #expect(game.points(for: .a) == 3)
        #expect(game.redo() == StageResult(stage: .match, winner: .a))
        #expect(game.winner == .a)
        #expect(game.match.history.points == history)
    }

    @Test("Best of five remains playable at 2–0 and ends at 3–0", arguments: [false, true], [false, true])
    func winStraight(useTeamB: Bool, tieBreaker: Bool) {
        let game = makeMatch(bestOf: .five, tieBreaker: tieBreaker)
        let side: Side = useTeamB ? .b : .a
        play(48, for: side, in: game)
        #expect(game.sets(for: side) == 2)
        #expect(game.sets(for: side.opponent) == 0)
        #expect(!game.isFinished)
        #expect(game.match.curGameNum == 1)
        #expect(game.points(for: .a) == 0)
        #expect(game.points(for: .b) == 0)
        #expect(game.addPoint(side) == nil)
        #expect(game.points(for: side) == 1)
        #expect(play(23, for: side, in: game) == StageResult(stage: .match, winner: side))
        #expect(game.sets(for: side) == 3)
        #expect(game.sets(for: side.opponent) == 0)
        #expect(game.winner == side)
        #expect(game.isFinished)
        let history = game.match.history.points
        #expect(game.addPoint(side) == nil)
        #expect(game.match.history.points == history)
    }

    @Test("Scoring reports the completed winner and number before advancing",
          arguments: [false, true], MatchRules.BestOf.allCases)
    func completedScoringResults(useTeamB: Bool, setQuantity: MatchRules.BestOf) {
        let game = makeMatch(bestOf: setQuantity)
        let side: Side = useTeamB ? .b : .a
        var firstGameResult: StageResult?
        var firstSetResult: StageResult?
        for set in 1...setQuantity.setsToWin {
            for number in 1...6 {
                for _ in 0..<3 { #expect(game.addPoint(side) == nil) }
                let result = game.addPoint(side)
                if number < 6 {
                    #expect(result == StageResult(stage: .game(number: number), winner: side))
                    #expect(game.match.curGameNum == number + 1)
                    if firstGameResult == nil { firstGameResult = result }
                } else if set < setQuantity.setsToWin {
                    #expect(result == StageResult(stage: .set(number: set), winner: side))
                    #expect(game.match.curGameNum == 1)
                    if firstSetResult == nil { firstSetResult = result }
                } else {
                    #expect(result == StageResult(stage: .match, winner: side))
                    #expect(game.isFinished)
                }
            }
        }
        #expect(firstGameResult == StageResult(stage: .game(number: 1), winner: side))
        #expect(firstSetResult == StageResult(stage: .set(number: 1), winner: side))
    }
}
