//
//  PlayerInput.swift
//  TenisScore
//
//  Created by Paulo Eduardo Barbosa da Silva on 07/12/26.
//

import SwiftUI

struct PlayerInput: View {
    @Binding var name: String
    var teams: Side

    var body: some View {
        HStack {
            TextField("Nome do jogador", text: $name)
            HStack {
                Text(teams.name)
                Image(systemName: "tennisball.fill")
            }.foregroundStyle(teams.color)
            Image(systemName: "line.3.horizontal")
                .draggable(name)
                .disabled(name.isEmpty)
        }
        .padding()
        .glassEffect()
    
    }
}
#Preview {
    @Previewable @State var name = ""
    PlayerInput(name: $name, teams: .a)
}
