import SwiftUI

struct TabBar: View {
    @ObservedObject var store: AppStore

    private let tabs: [(Tab, TabGlyph)] = [
        (.home, .home), (.library, .library), (.explore, .explore),
        (.dashboard, .dashboard), (.categories, .categories),
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.0) { tab, glyph in
                let selected = store.tab == tab
                Button {
                    store.go(tab)
                } label: {
                    glyph.icon(color: selected ? Theme.textPrimary : Theme.text42)
                        .frame(width: 52, height: 44)
                        .background(selected ? Theme.selectedChip : .clear)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                Spacer(minLength: 0)
            }
        }
        .padding(.horizontal, 6)
        .padding(.top, 8)
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
        .background(
            LinearGradient(
                colors: [Theme.background, Theme.background.opacity(0.85), Theme.background.opacity(0)],
                startPoint: .bottom, endPoint: .top
            )
        )
    }
}

private enum TabGlyph {
    case home, library, explore, dashboard, categories

    private var asset: String {
        switch self {
        case .home: return "tab-home"
        case .library: return "tab-library"
        case .explore: return "tab-explore"
        case .dashboard: return "tab-dashboard"
        case .categories: return "tab-categories"
        }
    }

    func icon(color: Color) -> some View {
        Image(asset)
            .resizable()
            .renderingMode(.template)
            .scaledToFit()
            .frame(width: 19, height: 19)
            .foregroundStyle(color)
    }
}
