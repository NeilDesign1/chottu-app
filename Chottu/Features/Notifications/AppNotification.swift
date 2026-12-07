import Foundation

struct AppNotification: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let detail: String
    let timeAgo: String
    var isUnread: Bool
    var reply: String = ""

    static let sample: [AppNotification] = [
        AppNotification(
            title: "Payment received",
            detail: "₹1,500 from Rahul for dinner.",
            timeAgo: "20 min",
            isUnread: true
        ),
        AppNotification(
            title: "Vadapav Order delivered",
            detail: "Swiggy order marked as delivered",
            timeAgo: "1 hr",
            isUnread: true,
            reply: "I got vadapav! thanks 😊"
        ),
        AppNotification(
            title: "Bill due tomorrow",
            detail: "Airtel postpaid, ₹799.",
            timeAgo: "5 hr",
            isUnread: false
        ),
    ]
}
