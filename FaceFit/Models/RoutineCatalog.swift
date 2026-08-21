import Foundation

struct Exercise: Identifiable {
    let index: Int
    let name: String
    let area: String
    let baseDuration: Int
    var id: Int { index }
}

struct Routine: Identifiable {
    let id: String
    let name: String
    let minutes: Int
    let desc: String
    let area: String
    let exercises: [Exercise]
}

struct RoutineCardInfo: Identifiable {
    let id: String
    let name: String
    let minutesLabel: String
    let image: String
}

import SwiftUI

private struct FeaturedInfo {
    let name: String
    let min: Int
    let area: String
    let desc: String
}

enum RoutineCatalog {
    static let pool: [String: [String]] = [
        "forehead": ["Brow Smoother", "Third Eye Press", "Temple Lift", "Forehead Sweep", "Surprise Brows", "Frown Release"],
        "eyes": ["Eye Circles", "Lower Lid Lift", "Outer Corner Smoother", "Blink Release", "Under-Eye Tap", "Wide Gaze Hold"],
        "cheeks": ["Cheek Lift", "Fish Face", "Puff & Hold", "Smile Smoother", "Cheekbone Press", "Air Roll"],
        "jawline": ["Jaw Release", "Chin Lift", "Lion's Breath", "Tongue Press", "Jaw Glide", "Masseter Massage"],
        "neck": ["Neck Stretch", "Platysma Lift", "Chin Tuck", "Collar Press", "Side Tilt", "Swan Reach"],
        "lips": ["Lip Pucker", "Smile Stretch", "O-E Stretch", "Nasolabial Smoother", "Lip Roll", "Corner Lift"],
    ]

    private static let featuredOrder = [
        "morning-lift", "full-face", "depuff", "jaw-unclench",
        "evening-wind-down", "desk-reset", "glow-boost", "smile-lines",
    ]

    private static let featured: [String: FeaturedInfo] = [
        "morning-lift": FeaturedInfo(name: "Morning Lift", min: 5, area: "cheeks", desc: "A short wake-up sequence for a brighter, lifted face. Light tapping and lymphatic sweeps to move overnight puffiness."),
        "full-face": FeaturedInfo(name: "Full Face", min: 15, area: "forehead", desc: "A comprehensive routine focused on tone and circulation across the whole face. Move through 12 exercises targeting the forehead, eyes, cheeks, jaw and neck."),
        "depuff": FeaturedInfo(name: "Depuff", min: 10, area: "eyes", desc: "Gentle lymphatic drainage around the eyes and cheekbones to release fluid and soften morning puffiness."),
        "jaw-unclench": FeaturedInfo(name: "Jaw Unclench", min: 5, area: "jawline", desc: "Release a tight jaw with masseter massage, tongue presses and slow glides. Good after a long day of screens."),
        "evening-wind-down": FeaturedInfo(name: "Wind Down", min: 8, area: "neck", desc: "Slow holds and breathwork to unwind the face and neck before sleep."),
        "desk-reset": FeaturedInfo(name: "Desk Reset", min: 4, area: "lips", desc: "A quick reset you can do at your desk without a mirror."),
        "glow-boost": FeaturedInfo(name: "Glow Boost", min: 6, area: "cheeks", desc: "Circulation-first sequence that brings colour to the cheeks before an event."),
        "smile-lines": FeaturedInfo(name: "Smile Lines", min: 7, area: "lips", desc: "Targeted work around the nasolabial folds and mouth corners."),
    ]

    static let categories: [(id: String, name: String)] = [
        ("depuff", "Depuffing"), ("glow-boost", "Glow Boost"), ("jaw-unclench", "Jaw Tension"),
        ("smile-lines", "Smile Lines"), ("morning-lift", "Morning"), ("evening-wind-down", "Evening"),
        ("desk-reset", "At the Desk"), ("full-face", "Full Face"),
    ]

    static let groups = ["LIFT & TONE", "LONG HOLD"]

    static let homePicks = ["morning-lift", "depuff"]
    static let recommended = ["full-face", "evening-wind-down"]
    static let quickEasy = ["desk-reset", "jaw-unclench"]

    /// 8 featured + 5 per area x 6 areas, matching the design's `allIds`.
    static let allIds: [String] = featuredOrder + Areas.all.flatMap { area in
        (1...5).map { "\(area.id)-\($0)" }
    }

    static func routine(for id: String) -> Routine {
        if let f = featured[id] {
            let order = ["forehead", "eyes", "cheeks", "jawline", "neck", "lips"]
            let n = min(12, max(5, Int((Double(f.min) * 1.2).rounded())))
            var exercises: [Exercise] = []
            for i in 0..<n {
                let area = order[i % order.count]
                let name = pool[area]![(i / order.count) % 6]
                exercises.append(Exercise(index: i, name: name, area: area, baseDuration: i % 3 == 0 ? 30 : 60))
            }
            return Routine(id: id, name: f.name, minutes: minutes(for: exercises), desc: f.desc, area: f.area, exercises: exercises)
        }

        let parts = id.split(separator: "-")
        let k = Int(parts.last ?? "1") ?? 1
        let areaId = parts.dropLast().joined(separator: "-")
        let area = Areas.area(areaId)
        let count = min(6, 3 + (k % 4))
        let names = Array(pool[area.id]!.prefix(count))
        let exercises = names.enumerated().map { i, name in
            Exercise(index: i, name: name, area: area.id, baseDuration: i % 3 == 2 ? 30 : 60)
        }
        let desc = "A series of \(area.name.lowercased()) exercises designed to build tone and circulation, including targeted holds, release work and lymphatic sweeps."
        return Routine(id: id, name: "\(area.name) \(k)", minutes: minutes(for: exercises), desc: desc, area: area.id, exercises: exercises)
    }

    /// The advertised minutes for a routine must always equal its real total exercise time.
    private static func minutes(for exercises: [Exercise]) -> Int {
        let totalSeconds = exercises.reduce(0) { $0 + $1.baseDuration }
        return max(1, Int((Double(totalSeconds) / 60).rounded()))
    }

    static func card(for id: String) -> RoutineCardInfo {
        let r = routine(for: id)
        let a = Areas.area(r.area)
        let image = featured[id] != nil ? "routine-\(id)" : a.icon
        return RoutineCardInfo(id: id, name: r.name, minutesLabel: "\(r.minutes) MINUTES", image: image)
    }
}
