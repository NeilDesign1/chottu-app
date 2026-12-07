import Foundation

struct Suggestion: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var preview: String
    var timeAgo: String
    var isUnread: Bool

    static let sample: [Suggestion] = [
        Suggestion(
            title: "Nvidia stock up by 12%",
            preview: "this is best time to invest in Nvidia base..",
            timeAgo: "20 min",
            isUnread: true
        ),
        Suggestion(
            title: "Your boss need attention!",
            preview: "from tech group found your boss need help..",
            timeAgo: "1 hr",
            isUnread: true
        ),
        Suggestion(
            title: "Hydration Reminder!",
            preview: "as i tracked your habit you should be hydra..",
            timeAgo: "5 hr",
            isUnread: false
        ),
    ]
}
