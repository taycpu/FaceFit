import SwiftUI

struct AreaListView: View {
    @ObservedObject var store: AppStore

    private var area: Area { Areas.area(store.areaId ?? Areas.all[0].id) }

    /// Ported from the design's `areaGroups`: for group index `gi`, items `i` in 1...4 map to
    /// routine number `gi*4+i`, wrapping back into 1...5 once past 5.
    private func groupItems(groupIndex gi: Int) -> [RoutineCardInfo] {
        (1...4).map { i -> String in
            let n = gi * 4 + i
            let k = n > 5 ? ((n - 1) % 5) + 1 : n
            return "\(area.id)-\(k)"
        }.map(RoutineCatalog.card(for:))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Button(action: store.back) {
                        ZStack {
                            Circle().fill(Theme.selectedChip)
                            Text("\u{2715}").font(.system(size: 15)).foregroundStyle(Theme.text80)
                        }
                        .frame(width: 29, height: 29)
                    }
                    .buttonStyle(.plain)
                    Spacer()
                    Text(area.name).font(Theme.sans(16.5, weight: .bold)).foregroundStyle(Theme.textPrimary)
                    Spacer()
                    Color.clear.frame(width: 29)
                }
                .padding(.vertical, 6)
                .padding(.bottom, 14)

                ForEach(Array(RoutineCatalog.groups.enumerated()), id: \.offset) { gi, label in
                    SectionHeader(title: label).padding(.top, 18).padding(.bottom, 6)
                    VStack(spacing: 0) {
                        ForEach(groupItems(groupIndex: gi)) { info in
                            RoutineRow(info: info) { store.openRoutine(info.id) }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 40)
        }
        .background(Theme.background)
    }
}
