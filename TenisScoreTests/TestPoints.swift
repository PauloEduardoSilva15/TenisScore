//
//  TestPoints.swift
//  TenisScoreTests
//
//  Created by João Duque Nardelli Wandermuren on 25/11/26.
//

import Testing
@testable import TenisScore

@Suite("Point scoring and undo")
@MainActor
struct TestPoints {
    @Test("Add point to a match", arguments: [1, 2, 3], [false, true])
    func testAddingPoints(howMany: Int, useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        #expect(play(howMany, for: side, in: game) == nil)
        #expect(game.points(for: side) == howMany)
        #expect(game.points(for: side.opponent) == 0)
    }

    @Test("Undo removes the most recently played point", arguments: [false, true])
    func testRemovingPoints(useTeamB: Bool) {
        let game = makeMatch()
        let side: Side = useTeamB ? .b : .a
        game.addPoint(side.opponent)
        game.addPoint(side)
        game.undo()
        #expect(game.points(for: side) == 0)
        #expect(game.points(for: side.opponent) == 1)
        #expect(game.match.history.points == [side.opponent])
    }

    @Test("Active game stores the exact points for each side")
    func returnRightNumberOfPointsOnGame() {
        let game = makeMatch()
        play(2, for: .a, in: game)
        game.addPoint(.b)
        #expect(game.points(for: .a) == 2)
        #expect(game.points(for: .b) == 1)
    }
}
