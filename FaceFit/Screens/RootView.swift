import SwiftUI

struct RootView: View {
    @StateObject private var store = AppStore()
    @Environment(\.scenePhase) private var scenePhase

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
        .fullScreenCover(isPresented: $store.showOnboarding) {
            OnboardingView(store: store)
        }
        .onChange(of: scenePhase) { _, phase in
            if phase != .active, store.screen == .player {
                store.playing = false
            }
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
