////
////  MatchSide.swift
////  TenisScore
////
////  Created by João Duque Nardelli Wandermuren on 23/11/26.
////
//
//import Foundation
//import SwiftData
//import SwiftUI
//
///// A persisted team participating on one side of a match.
/////
///// ## Overview
/////
///// A side groups one player for singles or two players for doubles, together with
///// its display name and color asset name. ``makeSides(teamNames:players:playerQuantity:randomizePlayers:)``
///// creates both sides from a validated player count and optionally randomizes
///// which players belong to each side.
/////
///// Equality and hashing use ``id`` rather than the side’s name, color, or player
///// order. The scoring models use that identity to associate points and wins
///// with the correct side. Keep the identifier unchanged while the side is used
///// as a dictionary key.
//@Model
//final class MatchSide {
//    /// The unique identifier used for side equality and hashing.
//    @Attribute(.unique)
//    var id: UUID = UUID()
//    
//    /// The team’s display name.
//    var name: String
//    
//    /// The players belonging to the side; their array order does not define scoring identity.
//    var players: [Player]
//    
//    /// The name of the color asset associated with the side.
//    var colorName: String
//    
//    /// Creates a side from its display details and players.
//    ///
//    /// - Parameters:
//    ///   - name: The team’s display name.
//    ///   - players: The team members. This initializer does not validate the count.
//    ///   - color: The color asset name to store.
//    init(name: String, players: [Player], color: String) {
//        self.name = name
//        self.players = players
//        self.colorName = color
//    }
//}
//
//extension MatchSide: Hashable {
//    
//    /// Compares sides by their unique identifiers.
//    static func == (lhs: MatchSide, rhs: MatchSide) -> Bool {
//        lhs.id == rhs.id
//    }
//    
//    /// Hashes the side’s unique identifier.
//    func hash(into hasher: inout Hasher) {
//        hasher.combine(id)
//    }
//}
//extension MatchSide {
//    
//    /// Creates the two sides for a singles or doubles match.
//    ///
//    /// Without randomization, singles assigns one input player to each side; doubles
//    /// assigns the first two players to the first side and the last two to the second.
//    /// Randomization changes membership while using each input position once.
//    ///
//    /// - Parameters:
//    ///   - teamNames: Names for the first and second sides, in that order.
//    ///   - players: Exactly two players for singles or four for doubles.
//    ///   - playerQuantity: The number of players required per side.
//    ///   - randomizePlayers: Whether to randomize team membership. Defaults to `true`.
//    /// - Returns: Two sides in creation order, using the `Team1` and `Team2` color assets.
//    /// - Throws: ``MatchSideError/wrongNumberOfPlayer`` if the player count does not
//    ///   match the selected format.
//    /// - Precondition: `teamNames` must contain at least two elements. Player uniqueness
//    ///   and team-name count are not validated here.
//    public static func makeSides(
//        teamNames: [String],
//        players: [Player],
//        playerQuantity: MatchPlayerQuantity,
//        randomizePlayers: Bool = true
//    ) throws -> [MatchSide] {
//
//        switch playerQuantity {
//        case .singles:
//            if players.count != 2 {
//                throw MatchSide.MatchSideError.wrongNumberOfPlayer
//            }
//
//            if randomizePlayers {
//                let player1 = Int.random(in: 0...1)
//
//                let player2 = abs((player1 - 1))
//
//                return [
//                    MatchSide(name: teamNames[0], players: [players[player1]], color: "Team1"),
//                    MatchSide(name: teamNames[1], players: [players[player2]], color: "Team2"),
//                ]
//            } else {
//                return [
//                    MatchSide(name: teamNames[0], players: [players[0]], color: "Team1"),
//                    MatchSide(name: teamNames[1], players: [players[1]], color: "Team2"),
//                ]
//            }
//
//        case .pairs:
//            if players.count != 4 {
//                throw MatchSide.MatchSideError.wrongNumberOfPlayer
//            }
//
//            if randomizePlayers {
//                var curPlayers: [Int] = []
//
//                while curPlayers.count < 4 {
//
//                    let curNumber = Int.random(in: 0...3)
//
//                    if curPlayers.contains(curNumber) {
//                        continue
//                    }
//
//                    curPlayers.append(curNumber)
//                }
//
//                return [
//                    MatchSide(
//                        name: teamNames[0],
//                        players: [
//                            players[curPlayers[0]], players[curPlayers[1]],
//                        ],
//                        color: "Team1"
//                    ),
//                    MatchSide(
//                        name: teamNames[1],
//                        players: [
//                            players[curPlayers[2]], players[curPlayers[3]],
//                        ],
//                        color: "Team2"
//                    ),
//                ]
//
//            } else {
//                return [
//                    MatchSide(
//                        name: teamNames[0],
//                        players: [players[0], players[1]],
//                        color: "Team1"
//                    ),
//                    MatchSide(
//                        name: teamNames[1],
//                        players: [players[2], players[3]],
//                        color: "Team2"
//                    ),
//                ]
//            }
//        }
//
//    }
//    
//    /// An error encountered while constructing both sides of a match.
//    enum MatchSideError: String, Error {
//        
//        /// The supplied player count does not match the selected singles or doubles format.
//        case wrongNumberOfPlayer =
//            "Wrong ammount of players while making MatchSides"
//    }
//}
