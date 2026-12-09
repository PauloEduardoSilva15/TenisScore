//
//  ScoreTeamCard.swift
//  TenisScore
//
//  Created by Vinicius de Brito on 26/11/26.
//
import SwiftUI

/// Component for the team color square with team name and score.
struct MatchScoreComponent: View {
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

        VStack {
            Text(match.teamName(for: side))
                .font(.title2.weight(.semibold))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .frame(maxWidth: .infinity)

            Text(
                side == .a ? match.score.setA : match.score.setB,
                format: .number
            )
            .font(.system(size: 66, weight: .bold))

            Text(matchSide.joined(separator: " · "))
                .lineLimit(2)
                .frame(maxWidth: .infinity)
            Spacer()
        }
        .foregroundStyle(.white)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 30)
                .fill(teamColor.backgroundColor)
                .glassEffect(
                    .regular.tint(teamColor.backgroundColor),
                    in: .rect(cornerRadius: 30)
                )
        }
    }
}
