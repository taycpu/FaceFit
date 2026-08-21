import SwiftUI

struct ExploreView: View {
    @ObservedObject var store: AppStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                searchField

                if store.hasQuery {
                    SectionHeader(title: "\(store.searchResultCount) RESULTS").padding(.top, 24).padding(.bottom, 4)
                    VStack(spacing: 0) {
                        ForEach(store.searchResults) { info in
                            RoutineRow(info: info) { store.openRoutine(info.id) }
                            Divider().overlay(Theme.cardBorder)
                        }
                    }
                } else {
                    SectionHeader(title: "BROWSE BY AREA").padding(.top, 24).padding(.bottom, 12)
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                        ForEach(Areas.all) { area in
                            AreaTile(area: area) { store.openArea(area.id) }
                        }
                    }

                    SectionHeader(title: "RECOMMENDED").padding(.top, 26).padding(.bottom, 12)
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 2), spacing: 10) {
                        ForEach(RoutineCatalog.recommended, id: \.self) { id in
                            RoutineCard(info: RoutineCatalog.card(for: id)) { store.openRoutine(id) }
                        }
                    }

                    SectionHeader(title: "QUICK & EASY").padding(.top, 26).padding(.bottom, 12)
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 2), spacing: 10) {
                        ForEach(RoutineCatalog.quickEasy, id: \.self) { id in
                            RoutineCard(info: RoutineCatalog.card(for: id)) { store.openRoutine(id) }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 108)
        }
        .background(Theme.background)
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Circle().strokeBorder(Theme.text40, lineWidth: 1.5).frame(width: 13, height: 13)
            TextField("Search for a routine", text: $store.query)
                .font(Theme.sans(14.5))
                .foregroundStyle(Theme.textPrimary)
        }
        .padding(.init(top: 11, leading: 14, bottom: 11, trailing: 14))
        .background(Theme.chip)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
