import SwiftUI

struct Area: Identifiable, Equatable {
    let id: String
    let name: String
    let code: String
    let tint: Color

    var icon: String { "area-\(id)" }
    var exerciseImage: String { "exercise-\(id)" }
}

enum Areas {
    static let all: [Area] = [
        Area(id: "forehead", name: "Forehead", code: "FH", tint: Color(hex: "#7d5340")),
        Area(id: "eyes", name: "Eyes", code: "EY", tint: Color(hex: "#d98f6f")),
        Area(id: "cheeks", name: "Cheeks", code: "CH", tint: Color(hex: "#c98a63")),
        Area(id: "jawline", name: "Jawline", code: "JW", tint: Color(hex: "#b4674c")),
        Area(id: "neck", name: "Neck", code: "NK", tint: Color(hex: "#8a6a56")),
        Area(id: "lips", name: "Lips", code: "LP", tint: Color(hex: "#a2453a")),
    ]

    static func area(_ id: String) -> Area {
        all.first { $0.id == id } ?? all[0]
    }
}
