//
//  ScoreView.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 26/11/26.
//

import SwiftUI

struct ScoreView: View {
    @Environment(\.colorScheme) private var colorScheme

    let viewModel: MatchViewModel

    var body: some View {
        VStack(alignment: .center) {
            Spacer()
            HStack {
                Text(
                    viewModel.winner.map {
                        "\(viewModel.match.teamName(for: $0)) venceu!"
                    } ?? "Placar"
                )
                .font(.title)
                .bold()
                .foregroundStyle(
                    .text
                )
                Spacer()
                TimelineView(.periodic(from: .now, by: 1)) { timeline in
                    Text(viewModel.formattedElapsedTime(at: timeline.date))
                        .monospacedDigit()
                }
            }
            .padding(8)
            Divider()
            HStack(spacing: 16) {
                VStack {
                    Text(viewModel.match.teamName(for: .a))
                        .foregroundStyle(Color("Team1"))
                        .font(.title2)
                        .bold()
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )

                    Text(viewModel.match.teamA.joined(separator: " • "))
                        .lineLimit(2)
                        .foregroundStyle(.text)
                    //                    .padding(1)
                }
                .frame(maxWidth: .infinity)

                VStack {
                    Text(viewModel.match.teamName(for: .b))
                        .foregroundStyle(Color("Team2"))
                        .font(.title2)
                        .bold()
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )

                    Text(viewModel.match.teamB.joined(separator: " • "))
                        .lineLimit(2)
                        .foregroundStyle(.text)
                    //                    .padding(1)
                }
                .frame(maxWidth: .infinity)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                VStack {
                    Text("\(viewModel.match.score.setA)")
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )
                }
                .foregroundStyle(Color("Team1"))
                .frame(maxWidth: .infinity)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.vertical, colorScheme == .dark ? 10 : 20)

                VStack {
                    Text("\(viewModel.match.score.setB)")
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )
                }
                .foregroundStyle(Color("Team2"))
                .frame(maxWidth: .infinity)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.vertical, colorScheme == .dark ? 10 : 20)
            }
            .overlay(alignment: .topLeading) {
                Text("Sets")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.text)
            }
            Spacer()
            Divider()
            Spacer()
            HStack(spacing: 16) {
                VStack {
                    Text("\(viewModel.match.score.gameA)")
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )
                }
                .foregroundStyle(Color("Team1"))
                .font(.largeTitle)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, colorScheme == .dark ? 10 : 20)

                VStack {
                    Text("\(viewModel.match.score.gameB)")
                        .padding(colorScheme == .dark ? 10 : 0)
                        .background(
                            colorScheme == .dark
                                ? .white.opacity(0.6) : .clear.opacity(0.6),
                            in: .rect(cornerRadius: 12)
                        )
                }
                .foregroundStyle(Color("Team2"))
                .frame(maxWidth: .infinity)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.vertical, colorScheme == .dark ? 10 : 20)
            }
            .padding(.vertical)
            .overlay(alignment: .topLeading) {
                Text("Games")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.text)
            }
        }
        .ignoresSafeArea(.all, edges: .bottom)
        .padding(.horizontal)
        .glassEffect(.regular, in: .rect(cornerRadius: 26.0))
    }
}
