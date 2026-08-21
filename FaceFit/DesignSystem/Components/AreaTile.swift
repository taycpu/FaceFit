import SwiftUI

struct AreaTile: View {
    let area: Area
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 9) {
                ZStack {
                    Circle().fill(area.tint)
                    Text(area.code)
                        .font(Theme.mono(11, weight: .medium))
                        .foregroundStyle(.white.opacity(0.88))
                }
                .frame(width: 42, height: 42)

                Text(area.name)
                    .font(Theme.sans(12.5, weight: .medium))
                    .foregroundStyle(Theme.textPrimary)
            }
            .padding(.init(top: 14, leading: 8, bottom: 11, trailing: 8))
            .frame(maxWidth: .infinity)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Theme.cardBorder))
        }
        .buttonStyle(.plain)
    }
}
