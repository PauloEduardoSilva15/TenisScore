import Foundation

/// Captures the completed result before active game and set references advance.
enum ScoringResult: Hashable {
    case game(winnerName: String, gameNumber: Int)
    case set(winnerName: String, setNumber: Int)
    case match(winnerName: String)

    var isMatch: Bool {
        if case .match = self { return true }
        return false
    }
}
