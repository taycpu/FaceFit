import SwiftUI

struct LibraryView: View {
    @ObservedObject var store: AppStore

    private var favoriteIds: [String] {
        RoutineCatalog.allIds.filter { store.favorites.contains($0) }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Text("My Library")
                    .font(Theme.sans(17, weight: .bold))
                    .foregroundStyle(Theme.textPrimary)
                    .padding(.vertical, 4)
                    .padding(.bottom, 8)

                if favoriteIds.isEmpty {
                    emptyState
                } else {
                    VStack(spacing: 0) {
                        ForEach(favoriteIds, id: \.self) { id in
                            RoutineRow(info: RoutineCatalog.card(for: id), showHeart: true) {
                                store.openRoutine(id)
                            }
                            Divider().overlay(Theme.cardBorder)
                        }
                    }
                    .padding(.top, 10)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 108)
        }
        .background(Theme.background)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "bookmark.fill")
                .font(.system(size: 34))
                .foregroundStyle(Theme.textPrimary.opacity(0.92))
            Text("Your library is empty")
                .font(Theme.sans(16, weight: .bold))
                .foregroundStyle(Theme.textPrimary)
            Text("Save a routine with the heart and your favorites, active series and recent sessions show up here.")
                .font(Theme.sans(12.5))
                .foregroundStyle(Theme.text45)
                .multilineTextAlignment(.center)
                .lineSpacing(3)
        }
        .padding(.horizontal, 40)
        .frame(height: 520)
    }
}
