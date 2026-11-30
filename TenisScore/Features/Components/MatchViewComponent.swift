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
                headerSectionCard()
                    .padding(.horizontal, paddingDefaultValueForThisView)
                    .padding(.top, paddingDefaultValueForThisView)
                
                CustomDivider(viewPadding: paddingDefaultValueForThisView)
                
                bodySectionCard(match)
                    .padding()
                
                FooterSectionCard(viewPadding: paddingDefaultValueForThisView)
            }
        }
    }
}

struct headerSectionCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack{
                Text("Partida de Tênis")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("24/Nov")
                    .font(.subheadline)
                    .foregroundStyle(.text)
            }
                        
            Text("2 vs 2 ∙ 5 Sets")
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
                ScoreTeamCard(side: match.sides[0], teamColor: .blue)
                    .aspectRatio(contentMode: .fit)
                ScoreTeamCard(side: match.sides[1], teamColor: .red)
                    .aspectRatio(contentMode: .fit)
            }
        }
    }
}

struct FooterSectionCard: View {
    private let cardCornerRadius: CGFloat = 28
    
    let viewPadding: CGFloat

    var body: some View {
        HStack {
            Text("Encerrada")
            Spacer()
            HStack(spacing: 6){
                Text("Time 1 venceu")
                Image(systemName: "tennisball.fill")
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
