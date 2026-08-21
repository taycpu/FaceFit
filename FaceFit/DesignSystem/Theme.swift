import SwiftUI

extension Color {
    init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        s.removeAll { $0 == "#" }
        var value: UInt64 = 0
        Scanner(string: s).scanHexInt64(&value)
        let r = Double((value >> 16) & 0xFF) / 255
        let g = Double((value >> 8) & 0xFF) / 255
        let b = Double(value & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum Theme {
    static let background = Color(hex: "#fbf6ef")
    static let card = Color.white
    static let cardBorder = Color(hex: "#2b1e17").opacity(0.07)
    static let chip = Color(hex: "#f1e7db")
    static let selectedChip = Color(hex: "#ece0d2")
    static let dashSelectedTab = Color(hex: "#e3d4c2")

    static let textPrimary = Color(hex: "#2b1e17")
    static let text90 = textPrimary.opacity(0.9)
    static let text85 = textPrimary.opacity(0.85)
    static let text82 = textPrimary.opacity(0.82)
    static let text80 = textPrimary.opacity(0.8)
    static let text75 = textPrimary.opacity(0.75)
    static let text70 = textPrimary.opacity(0.7)
    static let text60 = textPrimary.opacity(0.6)
    static let text55 = textPrimary.opacity(0.55)
    static let text50 = textPrimary.opacity(0.5)
    static let text45 = textPrimary.opacity(0.45)
    static let text42 = textPrimary.opacity(0.42)
    static let text40 = textPrimary.opacity(0.4)
    static let text35 = textPrimary.opacity(0.35)

    static let accent = Color(hex: "#c96a4f")
    static let dailyGoalMinutes = 5

    static let paywallGradient = LinearGradient(
        colors: [Color(hex: "#c4785a"), Color(hex: "#a45a3f"), Color(hex: "#7d3f2c")],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )

    /// The design's "DM Sans" / "DM Mono" web fonts aren't bundled here; system fonts stand in.
    static func sans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    static func mono(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }

    static func tracked(_ size: CGFloat, weight: Font.Weight = .medium) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}
