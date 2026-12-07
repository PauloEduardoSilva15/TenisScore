/// A card with one editable row per player of a team.
struct TeamCard: View {
    let title: String
    let color: Color
    let icon: String
    @Binding var players: [String]
    /// How many rows to show, according to the chosen format.
    let count: Int

    var body: some View {
        VStack(spacing: 0) {
            // min() evita crash se o array for menor que o formato.
            ForEach(0..<min(count, players.count), id: \.self) { index in
                if index > 0 { Divider() }
                PlayerRow(
                    name: $players[index],
                    placeholder: "Jogador \(index + 1) (opcional)",
                    teamTitle: title, color: color, icon: icon
                )
            }
        }
        .padding(.horizontal)
        .glassEffect(.regular, in: .rect(cornerRadius: 24))
    }
}

/// A text field for a player's name, with a capsule showing the team.
struct PlayerRow: View {
    @Binding var name: String
    let placeholder: String
    let teamTitle: String
    let color: Color
    let icon: String

    var body: some View {
        HStack {
            TextField(name, text: $name, prompt: Text(placeholder).foregroundStyle(.secondary))
                .textInputAutocapitalization(.words)
            Spacer()
            HStack {
                Text(teamTitle)
                Image(systemName: icon)
            }
            .font(.callout)
            .foregroundStyle(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(.white.opacity(0.7), in: .capsule)
        }
        .padding(.vertical, 14)
    }
}