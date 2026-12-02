////
////  SidePoints.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
///// A persisted point count associated with one side in one game.
/////
///// ## Overview
/////
///// ``Game`` creates one entry for each participating ``MatchSide``. Each entry
///// starts at zero and stores a raw point count, rather than tennis display values
///// such as 15, 30, or 40. The side relationship identifies whose score it is;
///// its position in the game’s relationship array is not a team identifier.
/////
///// A new game creates new entries. Completed-game and set totals are maintained
///// by ``MatchSet`` and ``Match``, respectively.
//@Model
//final class GameSidePoints {
//    /// The unique identifier for this score entry, separate from the side’s identifier.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    
//    /// The raw number of points earned by the side in this game.
//    var points: Int
//    
//    /// The side whose points this entry stores.
//    var matchSide: MatchSide
//    
//    /// Creates a zero-point entry for a side.
//    ///
//    /// - Parameter matchSide: The side associated with this entry.
//    init(matchSide: MatchSide) {
//        self.points = 0
//        self.matchSide = matchSide
//    }
//}
