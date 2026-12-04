import SwiftData
import Testing
@testable import TenisScore

@MainActor
struct NewMatchTests {
    @Test func switchingFormatsUsesOnlyTheVisiblePlayers() {
        var draft = NewMatchDraft()
        draft.teamA = [" Ana ", "Bea"]
        draft.teamB = ["Caio", "Davi"]

        let singles = draft.makeMatch()
        #expect(singles.format == .singles)
        #expect(singles.teamA == ["Ana"])
        #expect(singles.teamB == ["Caio"])

        draft.format = .pairs
        let pairs = draft.makeMatch()
        #expect(pairs.format == .pairs)
        #expect(pairs.teamA == ["Ana", "Bea"])
        #expect(pairs.teamB == ["Caio", "Davi"])
    }

    @Test func savedPairsKeepTheirNamesAndFourPlayerSlots() throws {
        var draft = NewMatchDraft()
        draft.format = .pairs
        draft.teamAName = "  Lobos "
        draft.teamBName = "Raios"
        draft.randomTeamPlayers = true
        let match = draft.makeMatch()

        let container = try ModelContainer(for: Match.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        try MatchRepository(context: container.mainContext).save(match)
        let repository = MatchRepository(context: ModelContext(container))
        let saved = try #require(try repository.fetch(by: match.id))

        #expect(saved.format == .pairs)
        #expect(saved.teamName(for: .a) == "Lobos")
        #expect(saved.teamName(for: .b) == "Raios")
        #expect((saved.teamA + saved.teamB).sorted() == ["Jogador 1", "Jogador 2", "Jogador 3", "Jogador 4"])
    }
}
