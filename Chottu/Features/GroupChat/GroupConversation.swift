import SwiftUI

/// Group-specific metadata that the Homescreen's generic `Conversation`
/// model doesn't carry (icon emoji/color, member roster) — looked up by
/// conversation id when a group row is opened.
struct GroupConversation {
    let id: ConversationID
    let displayName: String
    let emoji: String
    let color: Color
    let members: [String]
    let items: [GroupChatItem]

    var fullTitle: String { "\(displayName) \(emoji)" }
    var membersSubtitle: String {
        "\(members.count + 1) members · You, \(members.joined(separator: ", ")) + Chottu"
    }
}

extension GroupConversation {
    static let weekendTrip = GroupConversation(
        id: ConversationID(value: "weekend-trip"),
        displayName: "Weekend Trip",
        emoji: "🏔️",
        color: Color(red: 0x0d/255, green: 0x96/255, blue: 0x88/255),
        members: ["Priya", "Rohan"],
        items: GroupChatItem.weekendTripSample
    )

    /// Other Homescreen groups don't have a dedicated Figma example — a
    /// small reasonable default per group so every row is still functional.
    private static let fallbacks: [String: GroupConversation] = [
        "family": GroupConversation(
            id: ConversationID(value: "family"), displayName: "Family", emoji: "👨‍👩‍👧‍👦",
            color: Color(red: 0x3b/255, green: 0x82/255, blue: 0xf6/255),
            members: ["Mom", "Dad"], items: GroupChatItem.genericSample(groupName: "Family")
        ),
        "roomies": GroupConversation(
            id: ConversationID(value: "roomies"), displayName: "Roomies", emoji: "🏠",
            color: Color(red: 0x8b/255, green: 0x5c/255, blue: 0xf6/255),
            members: ["Alex", "Sam"], items: GroupChatItem.genericSample(groupName: "Roomies")
        ),
        "book-club": GroupConversation(
            id: ConversationID(value: "book-club"), displayName: "Book Club", emoji: "📚",
            color: Color(red: 0xe8/255, green: 0x96/255, blue: 0x1a/255),
            members: ["Priya", "Jordan"], items: GroupChatItem.genericSample(groupName: "Book Club")
        ),
        "design-team": GroupConversation(
            id: ConversationID(value: "design-team"), displayName: "Design Team", emoji: "🎨",
            color: Color(red: 0xec/255, green: 0x48/255, blue: 0x99/255),
            members: ["Priya", "Noah"], items: GroupChatItem.genericSample(groupName: "Design Team")
        ),
    ]

    /// A small rotating palette for user-created circles (the "Weekend Trip"
    /// teal is reserved for the Figma-sourced sample).
    private static let newCirclePalette: [Color] = [
        Color(red: 0x3b/255, green: 0x82/255, blue: 0xf6/255),
        Color(red: 0x8b/255, green: 0x5c/255, blue: 0xf6/255),
        Color(red: 0xe8/255, green: 0x96/255, blue: 0x1a/255),
        Color(red: 0xec/255, green: 0x48/255, blue: 0x99/255),
        ChottuColor.accentGreen,
    ]

    /// Builds a brand-new circle from the Create Circle flow: one member
    /// invite per selected contact, seeded only with the "you created this
    /// group" system card (no prior message history).
    static func freshlyCreated(name: String, members: [String]) -> GroupConversation {
        let id = ConversationID(value: "circle-\(UUID().uuidString.prefix(8).lowercased())")
        let color = newCirclePalette[abs(name.hashValue) % newCirclePalette.count]
        return GroupConversation(
            id: id,
            displayName: name,
            emoji: "👥",
            color: color,
            members: members,
            items: [GroupChatItem(kind: .createdGroupCard(memberCount: 1, inviteCount: members.count))]
        )
    }

    static func lookup(_ id: ConversationID) -> GroupConversation {
        if id == weekendTrip.id { return weekendTrip }
        return fallbacks[id.value] ?? GroupConversation(
            id: id, displayName: "Group", emoji: "💬",
            color: ChottuColor.accentBlue, members: [],
            items: GroupChatItem.genericSample(groupName: "the group")
        )
    }
}
