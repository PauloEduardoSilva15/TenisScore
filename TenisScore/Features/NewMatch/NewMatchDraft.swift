//
//  NewMatchDraft.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

/// Initialize a new match
struct NewMatchDraft {
    /// Quantity players in match. Singles or Pairs
    var format: MatchFormat = .singles
    /// Quantity of sets. 3 sets or 5 sets
    var bestOf: MatchRules.BestOf = .three
    /// Team A name
    var teamAName = ""
    /// Team B name
    var teamBName = ""
    /// Names of Team A players
    var teamA = ["", ""]
    /// Names of Team B players
    var teamB = ["", ""]
    /// Random players in teams
    var randomTeamPlayers = false
    /// Random players serve
    var randomServe = true

    
    /// Create a Match
    func makeMatch() -> Match {
        let count = format.playersPerTeam
        let enteredPlayers = teamA.prefix(count) + teamB.prefix(count)
        var players = enteredPlayers.enumerated().map { index, player in
            resolvedName(player, fallback: "Jogador \(index + 1)")
        }
        let shouldRandomize = randomTeamPlayers && count > 1
        if shouldRandomize { players.shuffle() }

        let firstServer: Side = randomServe && Bool.random() ? .b : .a
        let rules = MatchRules(bestOf: bestOf, usesTieBreak: false, firstServer: firstServer)
        return Match(teamA: Array(players.prefix(count)), teamB: Array(players.suffix(count)),
                     rules: rules, teamAName: resolvedName(teamAName, fallback: "Time A"),
                     teamBName: resolvedName(teamBName, fallback: "Time B"))
    }
    /// Formatted names
    private func resolvedName(_ input: String, fallback: String) -> String {
        let name = input.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? fallback : name
    }
}
