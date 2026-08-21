import Foundation

struct HistoryEntry: Codable, Identifiable {
    let id: UUID
    let routineId: String
    let name: String
    let minutesLabel: String
    let area: String
    let code: String
    let date: Date
    let minutes: Int

    init(routineId: String, name: String, minutes: Int, area: String, code: String, date: Date = Date()) {
        self.id = UUID()
        self.routineId = routineId
        self.name = name
        self.minutes = minutes
        self.minutesLabel = "\(minutes) min"
        self.area = area
        self.code = code
        self.date = date
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        routineId = try container.decode(String.self, forKey: .routineId)
        name = try container.decode(String.self, forKey: .name)
        minutesLabel = try container.decode(String.self, forKey: .minutesLabel)
        area = try container.decode(String.self, forKey: .area)
        code = try container.decode(String.self, forKey: .code)
        date = try container.decode(Date.self, forKey: .date)
        // Entries saved before the `minutes` field existed fall back to 0.
        minutes = try container.decodeIfPresent(Int.self, forKey: .minutes) ?? 0
    }

    var when: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) { return "TODAY" }
        if calendar.isDateInYesterday(date) { return "YESTERDAY" }
        let days = calendar.dateComponents([.day], from: date, to: Date()).day ?? 0
        return "\(days) DAYS AGO"
    }
}
