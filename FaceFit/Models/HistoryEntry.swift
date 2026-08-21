import Foundation

struct HistoryEntry: Codable, Identifiable {
    let id: UUID
    let routineId: String
    let name: String
    let minutesLabel: String
    let area: String
    let code: String
    let date: Date

    init(routineId: String, name: String, minutesLabel: String, area: String, code: String, date: Date = Date()) {
        self.id = UUID()
        self.routineId = routineId
        self.name = name
        self.minutesLabel = minutesLabel
        self.area = area
        self.code = code
        self.date = date
    }

    var when: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) { return "TODAY" }
        if calendar.isDateInYesterday(date) { return "YESTERDAY" }
        let days = calendar.dateComponents([.day], from: date, to: Date()).day ?? 0
        return "\(days) DAYS AGO"
    }
}
