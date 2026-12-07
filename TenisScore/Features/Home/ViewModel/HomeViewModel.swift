import Observation

@MainActor
@Observable
final class HomeViewModel {
    private(set) var matches: [Match] = []
    private(set) var loadFailed = false

    func load(from repository: MatchRepository) {
        do {
            matches = try repository.fetchAll()
            loadFailed = false
        } catch {
            loadFailed = true
        }
    }

    func delete(match: Match, from repository: MatchRepository) throws {
        try repository.delete(match)
        matches.removeAll { $0 === match }
    }
}
