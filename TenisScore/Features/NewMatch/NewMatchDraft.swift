//
//  NewMatchDraft.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 03/12/26.
//

import Foundation

struct NewMatchDraft {
    var format: MatchFormat = .singles
    var bestOf: MatchRules.BestOf = .three
    var teamAName = ""
    var teamBName = ""
    var teamA = ["", ""]
    var teamB = ["", ""]
    var randomTeamPlayers = false
    var randomServe = false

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

    private func resolvedName(_ input: String, fallback: String) -> String {
        let name = input.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? fallback : name
    }
}
