//
//  PointHistory.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// The record of who won each point, with support for undo and redo.
///
/// This history is the source of truth of a match. The scoreboard is never stored:
/// it is rebuilt by replaying ``points`` into a ``Score``. Because of that,
/// undoing a point also correctly reverts any game or set that the point had closed.
///
/// Recording a new point after an undo discards everything that could be redone.
/// Otherwise, redo would bring back a point from a "future" that no longer exists.
///
/// ```swift
/// var history = PointHistory()
/// history.record(.a)   // points: [.a]
/// history.record(.b)   // points: [.a, .b]
/// history.undo()       // points: [.a]
/// history.redo()       // points: [.a, .b]
/// ```
nonisolated struct PointHistory: Codable {
    /// The winner of each point, in the order the points were played..
    private(set) var points: [Side] = []
    
    /// Undone  points waiting to be redone. The last element is restored first.
    private var undone: [Side] = []

    /// Adds a point and discards anything that could be redone.
    ///
    /// - Parameter side: The side that won the point.
    mutating func record(_ side: Side) {
        points.append(side)
        undone.removeAll()
    }

    /// Removes the last point and keeps it available for ``redo()``.
    ///
    /// Does nothing if there are no points.
    mutating func undo() {
        guard let last = points.popLast() else { return }
        undone.append(last)
    }

    /// Restores the most recently undone point.
    ///
    /// - Returns: The side of the restored point, or `nil`if there was nothing to redo.
    @discardableResult
    mutating func redo() -> Side? {
        guard let last = undone.popLast() else { return nil }
        points.append(last)
        return last
    }
}
