import SwiftUI

/// A named participant in a group chat. Colors are assigned from a small
/// fixed palette hashed by name so any sender gets a stable, distinct color
/// without per-message bookkeeping (matches the Figma "Weekend Trip" chat:
/// Priya = purple, Rohan = teal, Chottu = orange).
struct GroupSender: Hashable {
    let name: String
    let color: Color

    var initial: String { String(name.prefix(1)).uppercased() }

    static let priya = GroupSender(name: "Priya", color: Color(red: 0x8b/255, green: 0x5c/255, blue: 0xf6/255))
    static let rohan = GroupSender(name: "Rohan", color: Color(red: 0x0d/255, green: 0x96/255, blue: 0x88/255))
    static let chottu = GroupSender(name: "Chottu", color: Color(red: 0xe8/255, green: 0x96/255, blue: 0x1a/255))
}

struct CostSplitCard {
    let subtitle: String
    let total: String
    let splitLabel: String
    let perPerson: String
}

struct SplitPaymentCard {
    struct Row: Identifiable {
        let id = UUID()
        let sender: GroupSender
        let amount: String
        let status: Status

        enum Status {
            case paying
            case request

            var label: String {
                switch self {
                case .paying: "Paying"
                case .request: "Request"
                }
            }

            var color: Color {
                switch self {
                case .paying: ChottuColor.accentGreen
                case .request: .secondary
                }
            }
        }
    }

    let title: String
    let subtitle: String
    let rows: [Row]
    let ctaTitle: String
}

struct GroupChatItem: Identifiable {
    let id = UUID()
    let kind: Kind

    enum Kind {
        case systemNote(String)
        case dateDivider(String)
        case message(sender: GroupSender?, isCurrentUser: Bool, text: String)
        case costSplitCard(sender: GroupSender, card: CostSplitCard)
        case splitPaymentCard(sender: GroupSender, card: SplitPaymentCard)
        case footerNote(String)
        case createdGroupCard(memberCount: Int, inviteCount: Int)
    }
}

extension GroupChatItem {
    /// Exact content from Figma node 555:26290 ("Weekend Trip" chat).
    static let weekendTripSample: [GroupChatItem] = [
        GroupChatItem(kind: .systemNote("Priya added Chottu to \"Weekend Trip 🏔️\"")),
        GroupChatItem(kind: .dateDivider("Today, 4:12 PM")),
        GroupChatItem(kind: .message(sender: .priya, isCurrentUser: false, text: "Should we book the Airbnb for the cabin trip?")),
        GroupChatItem(kind: .message(sender: .rohan, isCurrentUser: false, text: "Yes let's do it! Found one for $220/night 🏕️")),
        GroupChatItem(kind: .message(sender: nil, isCurrentUser: true, text: "@Chottu can you check if that's fair and split it 3 ways for 3 nights?")),
        GroupChatItem(kind: .message(sender: .chottu, isCurrentUser: false, text: "Checked nearby listings — $220/night is about 15% below average for similar cabins.")),
        GroupChatItem(kind: .costSplitCard(sender: .chottu, card: CostSplitCard(subtitle: "3 nights × $220/night", total: "$660 total", splitLabel: "÷ 3 people", perPerson: "$220 each"))),
        GroupChatItem(kind: .message(sender: .priya, isCurrentUser: false, text: "Perfect, let's book it! 🎉")),
        GroupChatItem(kind: .message(sender: .chottu, isCurrentUser: false, text: "Want me to reserve it and send a payment request to Priya and Rohan?")),
        GroupChatItem(kind: .splitPaymentCard(sender: .chottu, card: SplitPaymentCard(
            title: "Split payment · Cabin Airbnb",
            subtitle: "$660 total · $220 each",
            rows: [
                .init(sender: GroupSender(name: "You", color: ChottuColor.accentBlue), amount: "$220", status: .paying),
                .init(sender: .priya, amount: "$220", status: .request),
                .init(sender: .rohan, amount: "$220", status: .request),
            ],
            ctaTitle: "Request $220 from each"
        ))),
        GroupChatItem(kind: .message(sender: .rohan, isCurrentUser: false, text: "Sent! 💸")),
        GroupChatItem(kind: .footerNote("✅ Payment requests sent · Just now")),
    ]

    /// Lightweight placeholder conversation for groups that don't have a
    /// dedicated Figma example — keeps GroupChatView functional for every
    /// Homescreen group row, not just "Weekend Trip".
    static func genericSample(groupName: String) -> [GroupChatItem] {
        [
            GroupChatItem(kind: .dateDivider("Today")),
            GroupChatItem(kind: .message(sender: .priya, isCurrentUser: false, text: "Welcome to \(groupName)!")),
            GroupChatItem(kind: .message(sender: nil, isCurrentUser: true, text: "Glad to be here 👋")),
        ]
    }
}
