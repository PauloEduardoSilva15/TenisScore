//
//  MatchViewComponent.swift
//  TenisScore
//
//  Created by João Duque Nardelli Wandermuren on 26/11/26.
//

import SwiftUI

struct MatchViewComponent: View {
    let match: Match
    private let paddingDefaultValueForThisView: CGFloat = 18
    
    var body: some View {
        LiquidGlassCard {
            VStack {
                headerSectionCard(match: match)
                    .padding(.horizontal, paddingDefaultValueForThisView)
                    .padding(.top, paddingDefaultValueForThisView)
                
                CustomDivider(viewPadding: paddingDefaultValueForThisView)
                
                bodySectionCard(match)
                    .padding()
                
                FooterSectionCard(match: match, viewPadding: paddingDefaultValueForThisView)
            }
        }
    }
}

struct headerSectionCard: View {
    let match: Match

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack{
                Text("Partida de Tênis")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
            }
                        
            Text([match.format?.name, match.rules.bestOf.name].compactMap { $0 }.joined(separator: " ∙ "))
                .font(.footnote)
                .foregroundStyle(.text)
        }
    }
}

struct bodySectionCard: View {
    let match: Match
    
    init(_ match: Match) {
        self.match = match
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Resultado")
                .font(.footnote)
                .fontWeight(.medium)
                .foregroundStyle(.text)
            
            HStack(spacing: 12) {
                #warning("Fazer um init diferente para cada estilo de botao de times que tem (3 no total)")
                ScoreTeamCard(match: match, side: .a, teamColor: .red)
                ScoreTeamCard(match: match, side: .b, teamColor: .blue)
            }
        }
    }
}

struct FooterSectionCard: View {
    private let cardCornerRadius: CGFloat = 28
    
    let match: Match
    let viewPadding: CGFloat

    var body: some View {
        HStack {
            if match.isCancelled {
                Text("Cancelada")
                Spacer()
            } else if let winner = match.winner {
                Text("Encerrada")
                Spacer()
                Text("\(match.teamName(for: winner)) venceu")
                Image(systemName: "tennisball.fill")
            } else {
                Text("Em andamento")
                Spacer()
            }
        }
        .font(.subheadline)
        .fontWeight(.semibold)
        .foregroundStyle(.textColorCard)
        .padding(.horizontal, viewPadding)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(UnevenRoundedRectangle(
            topLeadingRadius: 0,
            bottomLeadingRadius: cardCornerRadius,
            bottomTrailingRadius: cardCornerRadius,
            topTrailingRadius: 0,
            style: .continuous
            )
        )
    }
}

struct CustomDivider: View {
    let viewPadding: CGFloat
    
    var body: some View {
        Rectangle()
            .fill(.text.opacity(0.3))
            .frame(height: 2)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, viewPadding)
    }
}

#Preview {
    NavigationView {
        MatchViewComponent(match: MatchViewComponent.preview)
    }
}
