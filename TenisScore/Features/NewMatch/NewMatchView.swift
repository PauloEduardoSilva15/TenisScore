//
//  NewMatchView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 26/11/26.
//

import SwiftUI

struct NewMatchView: View {
    @Environment(AppRouter.self) private var router

    @State private var draft = NewMatchDraft()

    private let verticalFieldPadding: CGFloat = 12
    private let horizontalFieldPadding: CGFloat = 15

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                FormSectionTitle("Tênis")

                HStack {
                    Text("Número de sets")
                        .foregroundStyle(
                            .text
                        )
                    Spacer()
                    Picker("Sets", selection: $draft.bestOf) {
                        ForEach(MatchRules.BestOf.allCases) {
                            Text($0.name)
                                .foregroundStyle(
                                    .text
                                )
                        }
                    }
                }
                .padding(.vertical, verticalFieldPadding)
                .padding(.horizontal, horizontalFieldPadding)
                .glassEffect(.regular.interactive(false), in: .rect(cornerRadius: 30))
                .padding(.bottom)

                HStack {
                    Text("Modalidade")
                        .foregroundStyle(.text)
                    Spacer()
                    Picker("Modalidade", selection: $draft.format) {
                        ForEach(MatchFormat.allCases, id: \.self) { format in
                            Text(format.name).tag(format)
                        }
                    }
                }
                .padding(.vertical, verticalFieldPadding)
                .padding(.horizontal, horizontalFieldPadding)
                .glassEffect(.regular, in: .rect(cornerRadius: 30))
            }
            .padding()

            teamFields("Time A", name: $draft.teamAName, players: $draft.teamA)
            teamFields("Time B", name: $draft.teamBName, players: $draft.teamB)

            VStack(alignment: .leading) {
                Toggle(isOn: $draft.randomTeamPlayers) {
                    Text("Sortear membros dos times")
                        .foregroundStyle(
                            .text
                        )
                }
                .padding(.vertical, verticalFieldPadding)
                .padding(.horizontal, horizontalFieldPadding)
                .glassEffect(.regular, in: .rect(cornerRadius: 30))
                .padding(.bottom, 7)

                Text(
                    "Com o sorteio, os jogadores podem mudar de time."
                )
                .font(.caption2)
                .foregroundStyle(.titleBtnText)
            }
            .padding()

            VStack(alignment: .leading) {
                Toggle(isOn: $draft.randomServe) {
                    Text("Saque aleatório")
                        .foregroundStyle(
                            .text
                        )
                }
                .padding(.vertical, verticalFieldPadding)
                .padding(.horizontal, horizontalFieldPadding)
                .glassEffect(.regular, in: .rect(cornerRadius: 30))
            }
            .padding(.horizontal)

            ConfirmButton("Iniciar partida") {
                router.push(.confirmMatchView(match: draft.makeMatch()))
            }
            .padding()
        }
        .scrollDismissesKeyboard(.immediately)
        .background {
            AppBackgroundImg(Image(.appBackgroundImg))
        }
        .navigationTitle("Nova partida")
        .toolbarTitleDisplayMode(.inlineLarge)
    }

    private func teamFields(_ title: String, name: Binding<String>, players: Binding<[String]>) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            FormSectionTitle(title)
            VStack(spacing: 12) {
                TextField("Nome do time", text: name)
                    .accessibilityLabel("Nome do time: \(title)")
                ForEach(0..<draft.format.playersPerTeam, id: \.self) { index in
                    Divider()
                    TextField("Jogador \(index + 1) (opcional)", text: players[index])
                        .accessibilityLabel("\(title), jogador \(index + 1)")
                }
            }
            .textInputAutocapitalization(.words)
            .padding()
            .glassEffect(.regular, in: .rect(cornerRadius: 24))
        }
        .padding(.horizontal)
    }
}

struct FormSectionTitle: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(.white)
    }
}

#Preview {
    NavigationView {
        NewMatchView()
    }
    .environment(AppRouter())
}
