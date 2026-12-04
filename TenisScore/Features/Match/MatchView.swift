//
//  OnMatchView.swift
//  TenisScore
//
//  Created by Igor Carrasco on 23/11/26.
//

import SwiftUI

struct MatchView: View {
    @Environment(AppRouter.self) private var router

    //    @Environment(MatchViewModel.self) private var viewModel
    private var viewModel: MatchViewModel

    init(match: Match) {
        self.viewModel = MatchViewModel(match: match)
    }

    var body: some View {
        VStack {
            ScoreView(viewModel: viewModel)

            Spacer()

            VStack {
                Text("Pontuação")
                    .font(.title)
                    .fontWeight(.semibold)

                HStack(spacing: 16) {
                    Button {
                        presentResult(viewModel.addPoint(.a))
                    } label: {
                        MatchScoreView(viewModel: viewModel, side: .a)
                    }

                    Button {
                        presentResult(viewModel.addPoint(.b))
                    } label: {
                        MatchScoreView(viewModel: viewModel, side: .b)
                    }
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                ServeTextCapsule(
                    viewModel.match.whoServes
                )
            }
            .padding()
            .glassEffect(.regular, in: .rect(cornerRadius: 30))
        }
        .padding()
        .background {
            AppBackgroundImg(Image("AppBackgroundImg"))
        }
        .navigationTitle("Partida em Andamento")
        .toolbarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.undo()
                } label: {
                    Image(systemName: "arrow.uturn.backward")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    presentResult(viewModel.redo())
                } label: {
                    Image(systemName: "arrow.uturn.forward")
                }
            }
        }
    }

    private func presentResult(_ result: StageResult?) {
        guard let result else { return }
        router.push(.endStageView(match: viewModel.match, result: result))
    }
}

//#Preview {
//    if let match = try? Match(
//        players: [
//            Player(name: "Paulo"), Player(name: "João"), Player(name: "Vini"),
//            Player(name: "Igor"),
//        ],
//        playerQuantity: .pairs,
//        setQuantity: .three
//    ) {
//        NavigationStack {
//            MatchView(match: match)
//        }
//        .environment(AppRouter())
//    } else {
//        Text("Unable to create the preview match.")
//    }
//}
