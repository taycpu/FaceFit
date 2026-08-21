import SwiftUI

struct RootView: View {
    @StateObject private var store = AppStore()

    var body: some View {
        ZStack(alignment: .bottom) {
            screenView
            if store.showTabs {
                TabBar(store: store)
            }
        }
        .background(Theme.background)
        .fullScreenCover(isPresented: $store.showPaywall) {
            PaywallView(store: store)
        }
    }

    @ViewBuilder
    private var screenView: some View {
        switch store.screen {
        case .home: HomeView(store: store)
        case .explore: ExploreView(store: store)
        case .categories: CategoriesView(store: store)
        case .dashboard: DashboardView(store: store)
        case .library: LibraryView(store: store)
        case .areaList: AreaListView(store: store)
        case .routineDetail: RoutineDetailView(store: store)
        case .player: PlayerView(store: store)
        }
    }
}
