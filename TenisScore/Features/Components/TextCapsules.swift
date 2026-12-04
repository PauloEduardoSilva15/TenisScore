//
//  TextCapsules.swift
//  TenisScore
//
//  Created by Igor Carrasco on 27/11/26.
//

import SwiftUI

struct ServeTextCapsule: View {
    let side: Side
    
    init(_ side: Side) {
        self.side = side
    }
    
    var body: some View {
        HStack {
            Circle()
                .frame(maxWidth: 10)
                .foregroundStyle(side.color)
                .padding(.leading)
            Text("Saque: \(side.name)")
                .font(.title3)
                .foregroundStyle(.textWhiteBg)
            Image(systemName: "figure.tennis")
                .padding(.trailing)
                .foregroundStyle(.textWhiteBg)
        }
        .frame(minWidth: 205, minHeight: 39)
        .background{
            Capsule()
                .foregroundStyle(.white)
        }
        .padding()
    }
}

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
            .background{
                Capsule()
                    .foregroundStyle(.white)
            }
    }
}
