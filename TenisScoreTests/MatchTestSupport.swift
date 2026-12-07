@testable import TenisScore

@MainActor
func makeMatch(bestOf: MatchRules.BestOf = .three, tieBreaker: Bool = true) -> MatchViewModel {
    let rules = MatchRules(bestOf: bestOf, usesTieBreak: tieBreaker, firstServer: .a)
    return MatchViewModel(match: Match(teamA: ["Nome 1"], teamB: ["Nome 2"], rules: rules))
}

@discardableResult
@MainActor
func play(_ points: Int, for side: Side, in game: MatchViewModel) -> StageResult? {
    var lastResult: StageResult?
    for _ in 0..<points {
        lastResult = game.addPoint(side)
    }
    return lastResult
}
