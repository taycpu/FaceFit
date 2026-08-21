import Foundation
import UserNotifications

enum ReminderScheduler {
    static func requestAndSchedule(hour: Int, minute: Int) {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            guard granted else { return }

            let content = UNMutableNotificationContent()
            content.title = "FaceFit"
            content.body = "Time for your 5-minute face routine."
            content.sound = .default

            var components = DateComponents()
            components.hour = hour
            components.minute = minute
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)

            let request = UNNotificationRequest(identifier: "daily-reminder", content: content, trigger: trigger)
            center.add(request)
        }
    }
}
