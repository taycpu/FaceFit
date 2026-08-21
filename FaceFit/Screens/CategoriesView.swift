import SwiftUI

struct CategoriesView: View {
    @ObservedObject var store: AppStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                SectionHeader(title: "BROWSE BY CATEGORY").padding(.top, 10).padding(.bottom, 12)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 2), spacing: 10) {
                    ForEach(RoutineCatalog.categories, id: \.id) { category in
                        let info = RoutineCatalog.card(for: category.id)
                        Button {
                            store.openRoutine(category.id)
                        } label: {
                            VStack(spacing: 10) {
                                ZStack {
                                    Circle().fill(info.tint)
                                    Text(info.code)
                                        .font(Theme.mono(11, weight: .medium))
                                        .foregroundStyle(.white.opacity(0.92))
                                }
                                .frame(width: 48, height: 48)

                                Text(category.name)
                                    .font(Theme.sans(13, weight: .bold))
                                    .foregroundStyle(Theme.textPrimary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.init(top: 16, leading: 12, bottom: 13, trailing: 12))
                            .frame(maxWidth: .infinity)
                            .background(Theme.card)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.cardBorder))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 58)
            .padding(.bottom, 108)
        }
        .background(Theme.background)
    }
}
