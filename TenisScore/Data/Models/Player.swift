////
////  Player.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
//
///// A persisted participant identified independently of their display name.
/////
///// ## Overview
/////
///// A player stores a name and a unique identifier. ``MatchSide`` groups players
///// into singles or doubles teams, and ``Game/whoServes`` references the player
///// selected to serve. Renaming a player does not change their identifier.
/////
///// Creating a player does not insert it into a SwiftData model context.
//@Model
//final class Player {
//    /// The unique identifier for this player.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    
//    /// The player’s display name; it does not need to be unique.
//    var name: String
//    
//    /// Creates a player with the supplied display name.
//    ///
//    /// - Parameter name: The name to display. This initializer does not validate or trim it.
//    init(name: String) {
//        self.name = name
//    }
//}
