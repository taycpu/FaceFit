import SwiftUI

/// 2-column grid card: tinted code circle over a name + minutes label.
struct RoutineCard: View {
    let info: RoutineCardInfo
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack {
                    Circle().fill(info.tint)
                    Text(info.code)
                        .font(Theme.mono(11, weight: .medium))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: 44, height: 44)

                Spacer(minLength: 0)

                VStack(alignment: .leading, spacing: 5) {
                    Text(info.name)
                        .font(Theme.sans(15, weight: .bold))
                        .foregroundStyle(Theme.textPrimary)
                    Text(info.minutesLabel)
                        .font(Theme.tracked(9.5))
                        .tracking(1.2)
                        .foregroundStyle(Theme.text45)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 132)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.cardBorder))
        }
        .buttonStyle(.plain)
    }
}

/// Horizontal row: circle, name + minutes, used in lists (search results, area list, favorites).
struct RoutineRow: View {
    let info: RoutineCardInfo
    let showHeart: Bool
    let action: () -> Void

    init(info: RoutineCardInfo, showHeart: Bool = false, action: @escaping () -> Void) {
        self.info = info
        self.showHeart = showHeart
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 13) {
                ZStack {
                    Circle().fill(info.tint)
                    Text(info.code)
                        .font(Theme.mono(10, weight: .medium))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: 40, height: 40)

                VStack(alignment: .leading, spacing: 5) {
                    Text(info.name)
                        .font(Theme.sans(15, weight: .bold))
                        .foregroundStyle(Theme.textPrimary)
                    Text(info.minutesLabel)
                        .font(Theme.tracked(9.5))
                        .tracking(1.2)
                        .foregroundStyle(Theme.text45)
                }

                Spacer()

                if showHeart {
                    Text("\u{2665}")
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.accent)
                }
            }
            .padding(.vertical, 13)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
