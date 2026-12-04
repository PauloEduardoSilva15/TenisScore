//
//  NewMatchView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 26/11/26.
//

import SwiftUI

struct NewMatchView: View {
    @Environment(AppRouter.self) private var router

//    @State private var playerQuantity: MatchPlayerQuantity = .singles
//    @State private var names = Array(repeating: "", count: 4)
    @State private var showInvalidInputsAlert = false
    
    
    @State private var teamA: [String] = []
    @State private var teamB: [String] = []
    
    @State private var bestOf: MatchRules.BestOf = .three
    @State private var playerQuantity: Int = 2
    @State private var randomTeamPlayers = false
    @State private var randomServe = false
    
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
                    Picker("Sets", selection: $bestOf) {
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
                    Text("Número de jogadores")
                        .foregroundStyle(
                            .text
                        )
                    Spacer()
                    Picker("Sets", selection: $playerQuantity) {
                        ForEach(["Singles", "Pairs"], id: \.self) {
                            Text($0)
                                .foregroundStyle(
                                    .text
                                )
                        }
                    }
                }
                .padding(.vertical, verticalFieldPadding)
                .padding(.horizontal, horizontalFieldPadding)
                .glassEffect(.regular, in: .rect(cornerRadius: 30))
            }
            .padding()

//            VStack(alignment: .leading) {
//                FormSectionTitle("Jogadores")
//
//                VStack {
//                    PlayersSection(
//                        playerQuantity: playerQuantity,
//                        names: $names
//                    )
//                }
//                .glassEffect(.regular, in: .rect(cornerRadius: 30))
//            }
//            .padding(.horizontal)

            VStack(alignment: .leading) {
                Toggle(isOn: $randomTeamPlayers) {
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
                    "Caso não selecione esse toggle, as equipes serão distribuídas em ordem de inserção"
                )
                .font(.caption2)
                .foregroundStyle(.titleBtnText)
            }
            .padding()

            VStack(alignment: .leading) {
                Toggle(isOn: $randomServe) {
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
                let rules: MatchRules = MatchRules(bestOf: bestOf, usesTieBreak: false, firstServer: .a)
                let match = Match(teamA: teamA, teamB: teamB, rules: rules)
                router.push(.confirmMatchView(match: match))
            }
            .padding()
        }
        .scrollDismissesKeyboard(.immediately)
        .background {
            AppBackgroundImg(Image(.appBackgroundImg))
        }
        .alert("Entradas inválidas", isPresented: $showInvalidInputsAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(
                "Preencha o nome de todos os jogadores para iniciar a partida."
            )
        }
        .navigationTitle("Nova partida")
        .toolbarTitleDisplayMode(.inlineLarge)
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
