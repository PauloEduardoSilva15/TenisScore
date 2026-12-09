//
//  ScoreTeamCard.swift
//  TenisScore
//
//  Created by Vinicius de Brito on 26/11/26.
//
import SwiftUI

/// Component for the squares of team cards with team color and the name of players.
struct ScoreTeamCard: View {
    public enum TeamColor {
        case blue
        case red

        var backgroundColor: Color {
            switch self {
            case .blue:
                return .team1
            case .red:
                return .team2
            }
        }
    }

    private let side: Side
    private let match: Match
    private let teamColor: TeamColor

    init(match: Match, side: Side, teamColor: TeamColor) {
        self.match = match
        self.side = side
        self.teamColor = teamColor
    }
    
    var matchSide: [String] {
        side == .a ? match.teamA : match.teamB
    }

    var body: some View {

        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(teamColor.backgroundColor)
                .glassEffect(
                    .regular.tint(teamColor.backgroundColor),
                    in: .rect(cornerRadius: 30)
                )
            VStack(spacing: 12) {
                Text(match.teamName(for: side))
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                Text(matchSide.joined(separator: " · "))
                    .foregroundStyle(.white)
            }
            .padding()
        }
    }
}
