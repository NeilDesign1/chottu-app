import Foundation

struct Schedule: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var detail: String
    var scheduleSummary: String
    var isOn: Bool
}

extension Schedule {
    static func from(instructions: String, repeatOption: String, time: Date, notify: Bool) -> Schedule {
        let timeString = time.formatted(date: .omitted, time: .shortened)
        let cadence: String
        switch repeatOption {
        case "Once": cadence = "Once at \(timeString)"
        case "Weekdays": cadence = "Every weekday at \(timeString)"
        case "Weekly": cadence = "Every week at \(timeString)"
        default: cadence = "Every day at \(timeString)"
        }
        return Schedule(
            title: "New Schedule",
            detail: instructions,
            scheduleSummary: cadence,
            isOn: true
        )
    }

    static let sample: [Schedule] = [
        Schedule(
            title: "Daily weather summary - Mumbai",
            detail: "It's 7am IST - send Steve his daily weather summary for Mumbai: today's conditions, high/low, rain chance and one line on what to expect. Fetch current weather with a web search first, then write it short and friendly.",
            scheduleSummary: "Every day at 7:00 AM • Next: Tue, Dec...",
            isOn: true
        )
    ]
}
