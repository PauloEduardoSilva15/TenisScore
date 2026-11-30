//
//  EndMatchView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 23/11/26.
//

import SwiftUI

struct EndMatchView: View {
    @Environment(AppRouter.self) private var router
    let match: Match
    
    let type: GameOrSet
    
    var body: some View {
        
        ZStack{
                AppBackgroundImg(Image("AppBackgroundImg"))
                
                VStack(spacing: 250){
                    WinnerCardView(match: match, type: type)
                    ConfirmButton("Voltar para o começo"){
                        router.popAll()
                    }
                    .padding()
                }.padding(.top, 250)
                
            
        }.ignoresSafeArea()
        
        
    }
}
private func makePreviewMatch() -> Match {
    let players = [
        Player(name: "Player 1"),
        Player(name: "Player 2")
    ]
    let match = try! Match(
        players: players,
        playerQuantity: .singles,
        setQuantity: .three,
        randomizePlayers: false
    )
    
    // Finishes the initial game. Match then starts a second game in the same set.
    
    for _ in 0...8{
        try! match.incrementPoints(for: match.teamA)
    }
    
    return match
}

#Preview {
    EndMatchView(match: makePreviewMatch(), type: .set)
        .environment(AppRouter())
}
