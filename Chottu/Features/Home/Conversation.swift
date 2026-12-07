import SwiftUI

struct ConversationID: Hashable, Sendable {
    let value: String
}

struct Conversation: Identifiable, Sendable {
    let id: ConversationID
    let name: String
    let avatarImageName: String
    let lastMessage: String
    let timestamp: String
    let unreadCount: Int?
    /// Set for circles created on-device (Create Circle flow), which have no
    /// bundled artwork — `ConversationRow` falls back to an emoji tile
    /// instead of `avatarImageName` when these are non-nil.
    let avatarEmoji: String?
    let avatarColor: Color?

    init(id: String, name: String, avatarImageName: String, lastMessage: String, timestamp: String, unreadCount: Int? = nil, avatarEmoji: String? = nil, avatarColor: Color? = nil) {
        self.id = ConversationID(value: id)
        self.name = name
        self.avatarImageName = avatarImageName
        self.lastMessage = lastMessage
        self.timestamp = timestamp
        self.unreadCount = unreadCount
        self.avatarEmoji = avatarEmoji
        self.avatarColor = avatarColor
    }
}

extension Conversation {
    static let chottu = Conversation(
        id: "chottu",
        name: "Chottu",
        avatarImageName: "ChottuAvatar",
        lastMessage: "Found a few travel strollers for Luca — interested?",
        timestamp: "11:38 PM",
        unreadCount: 2
    )

    static let sampleGroups: [Conversation] = [
        Conversation(id: "weekend-trip", name: "Weekend Trip", avatarImageName: "WeekendTripAvatar", lastMessage: "Rohan: Sent! 💸", timestamp: "4:15 PM", unreadCount: 2),
        Conversation(id: "family", name: "Family", avatarImageName: "FamilyAvatar", lastMessage: "Dinner reservation confirmed for 7 PM", timestamp: "2:40 PM"),
        Conversation(id: "roomies", name: "Roomies", avatarImageName: "RoomiesAvatar", lastMessage: "You: can someone grab milk", timestamp: "11:20 AM"),
        Conversation(id: "book-club", name: "Book Club", avatarImageName: "BookClubAvatar", lastMessage: "Priya: next book is Klara and the Sun", timestamp: "Yesterday", unreadCount: 2),
        Conversation(id: "design-team", name: "Design Team", avatarImageName: "DesignTeamAvatar", lastMessage: "Priya: next book is Klara and the Sun", timestamp: "Monday", unreadCount: 2)
    ]
}
