import Testing
@testable import TenisScore

@MainActor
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

    private func tieGames(at count: Int, in game: MatchViewModel) {
        for _ in 0..<count {
            play(4, for: .a, in: game)
            play(4, for: .b, in: game)
        }
    }

    @Test("Roll over to next set when a side wins 6 games", arguments: [false, true])
    func rollSetOnSixGames(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        #expect(play(24, for: side, in: game) == StageResult(stage: .set(number: 1), winner: side))
        #expect(game.sets(for: side) == 1)
        #expect(game.sets(for: side.opponent) == 0)
        #expect(game.match.curGameNum == 1)
        #expect(!game.isFinished)
    }

    @Test("At 5–5, winning one game keeps the same set active", arguments: [false, true])
    func dontRollSetOnGamesTiePlusOne(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        tieGames(at: 5, in: game)
        #expect(game.games(for: .a) == 5)
        #expect(game.games(for: .b) == 5)
        #expect(play(4, for: side, in: game) == StageResult(stage: .game(number: 11), winner: side))
        #expect(game.games(for: side) == 6)
        #expect(game.games(for: side.opponent) == 5)
        #expect(game.sets(for: .a) == 0)
        #expect(game.sets(for: .b) == 0)
    }

    @Test("Without a tie break, 6–5 continues and 7–5 wins the set", arguments: [false, true])
    func advantageSetNeedsTwoGameLead(useTeamB: Bool) {
        let game = makeMatch(tieBreaker: false)
        let side: Side = useTeamB ? .b : .a
        tieGames(at: 5, in: game)
        #expect(play(4, for: side, in: game) == StageResult(stage: .game(number: 11), winner: side))
        #expect(!game.match.score.isTieBreak)
        #expect(game.sets(for: side) == 0)
        #expect(play(4, for: side, in: game) == StageResult(stage: .set(number: 1), winner: side))
        #expect(game.sets(for: side) == 1)
        #expect(game.match.curGameNum == 1)
    }

    @Test("At 6–6, a tie break decides the set 7–6", arguments: [false, true])
    func tieBreakDecidesSet(useTeamB: Bool) {
        let game = makeMatch(tieBreaker: true)
        let side: Side = useTeamB ? .b : .a
        tieGames(at: 6, in: game)
        #expect(game.match.score.isTieBreak)
        play(5, for: side.opponent, in: game)
        #expect(play(6, for: side, in: game) == nil)
        #expect(game.sets(for: side) == 0)
        #expect(game.addPoint(side) == StageResult(stage: .set(number: 1), winner: side))
        #expect(game.sets(for: side) == 1)
        #expect(game.match.curGameNum == 1)
        #expect(!game.match.score.isTieBreak)
    }
}
