//
//  BottonConfirm.swift
//  TenisScore
//
//  Created by Vinicius de Brito on 26/11/26.
//

import SwiftUI

/// Component for the confirm button
public struct ConfirmButton: View {
    private let text: String
    private let action: () -> Void


    public init(_ text: String, action: @escaping () -> Void) {
        self.text = text
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(text)
                    .font(.body.weight(.medium))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(.btnBackground, in: Capsule())
            .glassEffect(.regular.tint(.btnBackground).interactive(), in: Capsule())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        Color(white: 0.9)
            .ignoresSafeArea()

        ConfirmButton("Iniciar primeiro game") {
            print("Botão pressionado")
        }
        .frame(width: 359)
    }
}
