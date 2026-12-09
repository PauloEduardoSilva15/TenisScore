//
//  MatchRepository.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation
import SwiftData



/// Repository of Match class
///
/// Receive the ModelContext for communicate between Views and Match Class
@MainActor
class MatchRepository {
    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }
    
    
    ///Return a array with all matchs
    func fetchAll() throws -> [Match] {
        try context.fetch(FetchDescriptor<Match>(
            sortBy: [
                SortDescriptor(\.createdAt, order: .reverse)
            ]
        ))
    }
    
    ///Return a specific match
    ///- Parameters:
    ///     - id: Match id for search
    func fetch(by id: UUID) throws -> Match? {
        var descriptor = FetchDescriptor<Match>(
            predicate: #Predicate { $0.id == id }
        )
        descriptor.fetchLimit = 1
        return try context.fetch(descriptor).first
    }
    
    ///Save a match in context
    func save(_ match: Match) throws {
        if match.modelContext == nil {
            context.insert(match)
        }
        try context.save()
    }
    
    
    ///Delete a match in context
    func delete(_ match: Match) throws {
        context.delete(match)
        try context.save()
    }
}
