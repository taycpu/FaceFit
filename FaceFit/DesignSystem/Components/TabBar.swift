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

    @ViewBuilder
    func icon(color: Color) -> some View {
        switch self {
        case .home:
            VStack(spacing: 0) {
                Triangle().fill(color).frame(width: 18, height: 7)
                Rectangle().fill(color).frame(width: 13, height: 9)
            }
        case .library:
            BookmarkShape().fill(color).frame(width: 15, height: 19)
        case .explore:
            HStack(spacing: 2) {
                Rectangle().fill(color).frame(width: 8, height: 8).rotationEffect(.degrees(45))
                Rectangle().fill(color).frame(width: 13, height: 13).rotationEffect(.degrees(45))
            }
        case .dashboard:
            HStack(alignment: .bottom, spacing: 3) {
                RoundedRectangle(cornerRadius: 1).fill(color).frame(width: 5, height: 10)
                RoundedRectangle(cornerRadius: 1).fill(color).frame(width: 5, height: 17)
            }
        case .categories:
            let grid = [GridItem(.fixed(6), spacing: 4), GridItem(.fixed(6), spacing: 4)]
            LazyVGrid(columns: grid, spacing: 4) {
                ForEach(0..<4, id: \.self) { _ in
                    Circle().fill(color).frame(width: 6, height: 6)
                }
            }
        }
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

private struct BookmarkShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY - rect.height * 0.3))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
