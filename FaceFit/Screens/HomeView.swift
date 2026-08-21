import SwiftUI

struct HomeView: View {
    @ObservedObject var store: AppStore

    private var dateLabel: String {
        let f = DateFormatter()
        f.dateFormat = "MMMM d"
        return f.string(from: Date()).uppercased()
    }

    private var weekdayLabel: String {
        let f = DateFormatter()
        f.dateFormat = "EEEE"
        return f.string(from: Date())
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header
                featuredCard
                searchEntry
                SectionHeader(title: "BROWSE BY AREA").padding(.top, 26).padding(.bottom, 12)
                areaGrid
                SectionHeader(title: "TODAY'S PICKS").padding(.top, 26).padding(.bottom, 12)
                picksGrid
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 108)
        }
        .background(Theme.background)
    }

    private var header: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 6) {
                Text(dateLabel)
                    .font(Theme.mono(11, weight: .medium))
                    .tracking(1.5)
                    .foregroundStyle(Theme.text45)
                Text(weekdayLabel)
                    .font(Theme.sans(34, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
            }
            Spacer()
            HStack(spacing: 8) {
                HStack(spacing: 5) {
                    Circle().strokeBorder(Theme.accent.opacity(0.8), lineWidth: 1.5).frame(width: 13, height: 13)
                    Text("\(store.sessionsDone)")
                        .font(Theme.sans(13, weight: .medium))
                        .foregroundStyle(Theme.textPrimary)
                }
                .padding(.init(top: 6, leading: 9, bottom: 6, trailing: 11))
                .background(Theme.chip)
                .clipShape(Capsule())

                Button(action: store.openPaywall) {
                    ZStack(alignment: .topTrailing) {
                        Circle().fill(Color(hex: "#e0d0bd")).frame(width: 29, height: 29)
                        Circle().fill(Color(hex: "#e0503f")).frame(width: 8, height: 8)
                            .overlay(Circle().stroke(Theme.background, lineWidth: 1.5))
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 6)
        .padding(.bottom, 18)
    }

    private var featuredCard: some View {
        Button {
            store.openRoutine("morning-lift")
        } label: {
            VStack(alignment: .leading, spacing: 0) {
                Text("5 MINUTES")
                    .font(Theme.mono(10.5, weight: .medium))
                    .tracking(1.8)
                    .foregroundStyle(Theme.text50)
                Text("Morning Lift")
                    .font(Theme.sans(27, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                    .padding(.top, 7)
                circleCluster
                    .padding(.top, 16)
            }
            .padding(.init(top: 20, leading: 20, bottom: 0, trailing: 20))
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 236)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Theme.cardBorder))
            .overlay(alignment: .bottom) {
                LinearGradient(
                    colors: [Theme.card.opacity(0), Theme.card.opacity(0.45), Theme.card],
                    startPoint: .top, endPoint: .bottom
                )
                .frame(height: 70)
                .allowsHitTesting(false)
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .contentShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
    }

    private var circleCluster: some View {
        let sizes: [(CGFloat, Color, CGFloat)] = [
            (36, Color(hex: "#7d5340"), 0), (46, Color(hex: "#d98f6f"), 10), (32, Color(hex: "#5e4034"), 0),
            (52, Color(hex: "#e0c3a6"), 0), (34, Color(hex: "#8a4f45"), 12), (40, Color(hex: "#8a5a44"), 0),
            (54, Color(hex: "#f0b8a4"), 0), (36, Color(hex: "#b4674c"), 8), (44, Color(hex: "#a97e8e"), 0),
            (30, Color(hex: "#cbb8a4"), 10),
        ]
        return HStack(spacing: 9) {
            ForEach(Array(sizes.enumerated()), id: \.offset) { _, item in
                Circle().fill(item.1).frame(width: item.0, height: item.0).padding(.top, item.2)
            }
        }
        .frame(width: 290, alignment: .leading)
        .clipped()
    }

    private var searchEntry: some View {
        Button {
            store.go(.explore)
        } label: {
            HStack(spacing: 10) {
                Circle().strokeBorder(Theme.text40, lineWidth: 1.5).frame(width: 13, height: 13)
                Text("Search for a routine")
                    .font(Theme.sans(14.5))
                    .foregroundStyle(Theme.text42)
                Spacer()
            }
            .padding(.init(top: 11, leading: 14, bottom: 11, trailing: 14))
            .background(Theme.chip)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .padding(.top, 14)
    }

    private var areaGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
            ForEach(Areas.all) { area in
                AreaTile(area: area) { store.openArea(area.id) }
            }
        }
    }

    private var picksGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 2), spacing: 10) {
            ForEach(RoutineCatalog.homePicks, id: \.self) { id in
                RoutineCard(info: RoutineCatalog.card(for: id)) { store.openRoutine(id) }
            }
        }
    }
}
