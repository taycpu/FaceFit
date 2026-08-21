import Foundation
import Combine

enum Tab: CaseIterable {
    case home, explore, categories, dashboard, library
}

enum Screen: Equatable {
    case home, explore, categories, dashboard, library
    case areaList, routineDetail, player

    init(tab: Tab) {
        switch tab {
        case .home: self = .home
        case .explore: self = .explore
        case .categories: self = .categories
        case .dashboard: self = .dashboard
        case .library: self = .library
        }
    }
}

enum DashboardTab {
    case stats, history
}

@MainActor
final class AppStore: ObservableObject {
    @Published var screen: Screen = .home
    @Published var tab: Tab = .home
    @Published var areaId: String?
    @Published var routineId: String?

    @Published var favorites: Set<String>
    @Published var customDurations: [String: Int]

    @Published var stepIndex = 0
    @Published var remaining = 30
    @Published var playing = true

    @Published var showPaywall = false
    @Published var query = ""
    @Published var dashboardTab: DashboardTab = .stats

    @Published var history: [HistoryEntry]
    @Published var sessionsDone: Int

    private let persistence = Persistence()
    private var timer: Timer?
    private var navStack: [Screen] = []

    init() {
        favorites = persistence.loadFavorites()
        customDurations = persistence.loadDurations()
        history = persistence.loadHistory()
        sessionsDone = persistence.loadSessionsDone()

        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
    }

    deinit {
        timer?.invalidate()
    }

    // MARK: - Derived data

    var currentRoutine: Routine? {
        routineId.map(RoutineCatalog.routine(for:))
    }

    var currentArea: Area {
        Areas.area(currentRoutine?.area ?? areaId ?? Areas.all[0].id)
    }

    func duration(for routine: Routine, exerciseIndex: Int) -> Int {
        customDurations["\(routine.id):\(exerciseIndex)"] ?? routine.exercises[exerciseIndex].baseDuration
    }

    var showTabs: Bool {
        switch screen {
        case .home, .explore, .categories, .dashboard, .library: return true
        case .areaList, .routineDetail, .player: return false
        }
    }

    var trimmedQuery: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    var hasQuery: Bool { !trimmedQuery.isEmpty }

    private var matchingIds: [String] {
        guard hasQuery else { return [] }
        return RoutineCatalog.allIds.filter {
            RoutineCatalog.routine(for: $0).name.lowercased().contains(trimmedQuery)
        }
    }

    var searchResultCount: Int { matchingIds.count }

    var searchResults: [RoutineCardInfo] {
        matchingIds.prefix(12).map(RoutineCatalog.card(for:))
    }

    var glowPercent: Int { min(100, sessionsDone * 14) }
    var streakLabel: String { sessionsDone > 0 ? "\(sessionsDone) days" : "\u{2013}" }
    var minutesLabel: String { sessionsDone > 0 ? "\(sessionsDone * Theme.dailyGoalMinutes) min" : "\u{2013}" }

    // MARK: - Navigation

    func go(_ destination: Tab) {
        navStack.removeAll()
        tab = destination
        screen = Screen(tab: destination)
    }

    func openArea(_ id: String) {
        navStack.append(screen)
        areaId = id
        screen = .areaList
    }

    func openRoutine(_ id: String) {
        navStack.append(screen)
        routineId = id
        screen = .routineDetail
    }

    func back() {
        if screen == .player {
            playing = false
        }
        screen = navStack.popLast() ?? Screen(tab: tab)
    }

    func openPaywall() { showPaywall = true }
    func closePaywall() { showPaywall = false }

    // MARK: - Favorites & durations

    func isFavorite(_ id: String) -> Bool { favorites.contains(id) }

    func toggleFavorite(_ id: String) {
        if favorites.contains(id) {
            favorites.remove(id)
        } else {
            favorites.insert(id)
        }
        persistence.saveFavorites(favorites)
    }

    func adjustDuration(routineId: String, exerciseIndex: Int, base: Int, by delta: Int) {
        let key = "\(routineId):\(exerciseIndex)"
        let current = customDurations[key] ?? base
        customDurations[key] = min(180, max(15, current + delta))
        persistence.saveDurations(customDurations)
    }

    // MARK: - Player

    func startRoutine() {
        guard let routine = currentRoutine, !routine.exercises.isEmpty else { return }
        navStack.append(screen)
        stepIndex = 0
        remaining = duration(for: routine, exerciseIndex: 0)
        playing = true
        screen = .player
    }

    func togglePlay() { playing.toggle() }

    func prevStep() {
        guard let routine = currentRoutine else { return }
        stepIndex = max(0, stepIndex - 1)
        remaining = duration(for: routine, exerciseIndex: stepIndex)
    }

    func nextStep() {
        guard let routine = currentRoutine else { return }
        if stepIndex + 1 < routine.exercises.count {
            stepIndex += 1
            remaining = duration(for: routine, exerciseIndex: stepIndex)
        } else {
            finish()
        }
    }

    private func finish() {
        guard let routine = currentRoutine else { return }
        let area = Areas.area(routine.area)
        let entry = HistoryEntry(
            routineId: routine.id, name: routine.name, minutesLabel: "\(routine.minutes) min",
            area: area.id, code: area.code
        )
        history.insert(entry, at: 0)
        sessionsDone += 1
        playing = false
        go(.dashboard)
        persistence.saveHistory(history)
        persistence.saveSessionsDone(sessionsDone)
    }

    private func tick() {
        guard screen == .player, playing, let routine = currentRoutine else { return }
        if remaining > 1 {
            remaining -= 1
            return
        }
        if stepIndex + 1 < routine.exercises.count {
            stepIndex += 1
            remaining = duration(for: routine, exerciseIndex: stepIndex)
        } else {
            finish()
        }
    }
}
