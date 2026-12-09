//
//  Persistence.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation
import SwiftData


/// Control Container for persitence of SwiftData Model
enum Persistence {
    /// The schema for the SwiftData ModelContainer
    static let schema = Schema([
        Match.self
    ])

    /// ModelContainter for the SwiftData access by repositories
    static let container: ModelContainer = {
        let configuration = ModelConfiguration("TenisScore", isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: configuration)
            
        } catch {
            fatalError("Falha ao criar container do banco de dados: \(error)")
        }
        
    }()
}
