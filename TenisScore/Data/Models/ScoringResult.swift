//import Foundation
//
///// An immutable description of the highest-level result completed by a scoring action.
/////
///// ## Overview
/////
///// ``Match/incrementPoints(for:)`` captures the winner’s name and the completed
///// game or set number before advancing the active references. The result lets
///// a winner screen describe what just ended even though the match already points
///// to the next game or set.
/////
///// A scoring action returns only one result: a match result takes precedence over
///// a set result, which takes precedence over a game result. Names and numbers
///// are copied values and do not change when the models are later updated.
//enum ScoringResult: Hashable {
//    
//    /// A completed game, with the winner’s name and its one-based number within the set.
//    case game(winnerName: String, gameNumber: Int)
//    
//    /// A completed set, with the winner’s name and its one-based number within the match.
//    case set(winnerName: String, setNumber: Int)
//    
//    /// A completed match, with the winner’s name.
//    case match(winnerName: String)
//    
//    /// Whether this result represents completion of the entire match.
//    var isMatch: Bool {
//        if case .match = self { return true }
//        return false
//    }
//}
