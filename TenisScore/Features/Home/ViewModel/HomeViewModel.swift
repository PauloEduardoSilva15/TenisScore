import Observation


/// ViewModel of Home screen
@MainActor
@Observable
final class HomeViewModel {
    /// The array of match
    private(set) var matches: [Match] = []
    /// Checks if the loading failed
    private(set) var loadFailed = false

    /// Load all Matchs in MatchRepository
    /// - parameters:
    ///     - repository: Contains database communicate with matches
    func load(from repository: MatchRepository) {
        do {
            matches = try repository.fetchAll()
            loadFailed = false
        } catch {
            loadFailed = true
        }
    }
    /// Delete specific match in database and in program
    ///- parameters:
    ///     - match: The match to be deleted
    ///     - repository: Contains database communicate with matches
    func delete(match: Match, from repository: MatchRepository) throws {
        try repository.delete(match)
        matches.removeAll { $0 === match }
    }
}
