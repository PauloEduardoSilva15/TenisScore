//
//  PointHistory.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// The record of who won each point, with undo and redo.
///
/// Recording a new point discards the redo stack.
/// Há um detalhe: se você desfizer e marcar um ponto novo, o undone é apagado. Senão, o refazer traria de volta um ponto de um "futuro" que não existe mais.
nonisolated struct PointHistory: Codable {
    /// Points in the order they were played.
    private(set) var points: [Side] = []
    private var undone: [Side] = []

    /// Adds a point and discards anything that could be redone.
    mutating func record(_ side: Side) {
        points.append(side)
        undone.removeAll()
    }

    /// Removes the last point, if there is one.
    mutating func undo() {
        guard let last = points.popLast() else { return }
        undone.append(last)
    }

    /// Restores the last undone point, if there is one.
    @discardableResult
    mutating func redo() -> Side? {
        guard let last = undone.popLast() else { return nil }
        points.append(last)
        return last
    }
}
