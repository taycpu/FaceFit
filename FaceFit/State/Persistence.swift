import Foundation

final class Persistence {
    private let defaults = UserDefaults.standard

    private enum Keys {
        static let favorites = "favorites"
        static let durations = "customDurations"
        static let history = "history"
        static let sessionsDone = "sessionsDone"
    }

    func loadFavorites() -> Set<String> {
        Set(defaults.stringArray(forKey: Keys.favorites) ?? [])
    }

    func saveFavorites(_ favorites: Set<String>) {
        defaults.set(Array(favorites), forKey: Keys.favorites)
    }

    func loadDurations() -> [String: Int] {
        defaults.dictionary(forKey: Keys.durations) as? [String: Int] ?? [:]
    }

    func saveDurations(_ durations: [String: Int]) {
        defaults.set(durations, forKey: Keys.durations)
    }

    func loadHistory() -> [HistoryEntry] {
        guard let data = defaults.data(forKey: Keys.history) else { return [] }
        return (try? JSONDecoder().decode([HistoryEntry].self, from: data)) ?? []
    }

    func saveHistory(_ history: [HistoryEntry]) {
        guard let data = try? JSONEncoder().encode(history) else { return }
        defaults.set(data, forKey: Keys.history)
    }

    func loadSessionsDone() -> Int {
        defaults.integer(forKey: Keys.sessionsDone)
    }

    func saveSessionsDone(_ count: Int) {
        defaults.set(count, forKey: Keys.sessionsDone)
    }
}
