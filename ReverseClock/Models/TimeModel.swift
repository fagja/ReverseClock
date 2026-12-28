import Foundation

struct TimeModel {
    let hour: Int
    let minute: Int
    let second: Int

    static func current() -> TimeModel {
        let calendar = Calendar.current
        let now = Date()
        return TimeModel(
            hour: calendar.component(.hour, from: now),
            minute: calendar.component(.minute, from: now),
            second: calendar.component(.second, from: now)
        )
    }
}
