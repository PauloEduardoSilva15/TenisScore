//
//  TextCapsules.swift
//  TenisScore
//
//  Created by Igor Carrasco on 27/11/26.
//

import SwiftUI

/// Component for standard tag text to show who serve.
///
/// - Parameter match: receives a ``Match`` to keep track of who servers
struct ServeTextCapsule: View {
    private let cardCornerRadius: CGFloat = 28.0

    let match: Match
    let viewPadding: CGFloat = 16.0

    var body: some View {
        HStack {
            Text("Saque do Game:")
            Spacer()

            Text(
                "\(match.teamName(for: match.whoServes)) \(match.whoServes == .a ? match.teamA.randomElement()! : match.teamB.randomElement()!)"
            )
            Image(systemName: "figure.tennis")
                .foregroundStyle(
                    match.whoServes.color
                )
        }
        .font(.subheadline)
        .fontWeight(.semibold)
        .foregroundStyle(.textColorCard)
        .padding(.horizontal, viewPadding)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: 0,
                bottomLeadingRadius: cardCornerRadius,
                bottomTrailingRadius: cardCornerRadius,
                topTrailingRadius: 0,
                style: .continuous
            )
        )
    }
}

/// View component for style text with a capsule background.
struct TextCapsule: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text)
            .font(.title3)
            .foregroundStyle(.textWhiteBg)
            .frame(minWidth: 205, minHeight: 39)
            .background {
                Capsule()
                    .foregroundStyle(.white)
            }
    }
}
