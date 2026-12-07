//
//  Playerslist.swift
//  TenisScore
//
//  Created by Paulo Eduardo Barbosa da Silva on 07/12/26.
//
import SwiftUI

struct Playerslist: View {
    @State var players = ["", "", "", ""]

    var body: some View {
        VStack {
            Text("Jogadores")
                .foregroundStyle(.white)
            PlayerInput(name: $players[0], teams: .a)
                .dropDestination(for: String.self) { items, _ in
                    move(dragged: items.first, to: 0)
                }
            PlayerInput(name: $players[1], teams: .a)
                .dropDestination(for: String.self) { items, _ in
                    move(dragged: items.first, to: 1)
                }
            Image(systemName: "xmark")
                .padding()
                .foregroundStyle(Color.white)
            PlayerInput(name: $players[2], teams: .b)
                .dropDestination(for: String.self) { items, _ in
                    move(dragged: items.first, to: 2)
                }
            PlayerInput(name: $players[3], teams: .b)
                .dropDestination(for: String.self) { items, _ in
                    move(dragged: items.first, to: 3)
                }
        }
        .multilineTextAlignment(.leading)
        .padding()
    }

    private func move(dragged: String?, to targetIndex: Int) -> Bool {
        guard let dragged,
              let sourceIndex = players.firstIndex(of: dragged),
              sourceIndex != targetIndex else { return false }
        players.swapAt(sourceIndex, targetIndex)
        return true
    }
}
#Preview {
    ZStack{
        AppBackgroundImg(Image(.appBackgroundImg))
        Playerslist()
    }
    
}
