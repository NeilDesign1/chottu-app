import SwiftUI

/// Matches the Figma Homescreen's 5-icon floating tab bar: icon-only (no
/// labels), selected tab rendered with the filled SF Symbol variant,
/// unselected tabs with the outline variant.
private enum RootTab: Hashable {
    case chats, activity, apps, rewards, profile

    var title: String {
        switch self {
        case .chats: "Chats"
        case .activity: "Activity"
        case .apps: "Apps"
        case .rewards: "Rewards"
        case .profile: "Profile"
        }
    }

    func symbol(selected: Bool) -> String {
        switch self {
        case .chats: selected ? "message.fill" : "message"
        case .activity: selected ? "bell.fill" : "bell"
        case .apps: selected ? "square.grid.2x2.fill" : "square.grid.2x2"
        case .rewards: selected ? "gift.fill" : "gift"
        case .profile: selected ? "person.fill" : "person"
        }
    }
}

struct RootTabView: View {
    @State private var selected: RootTab = .chats

    var body: some View {
        TabView(selection: $selected) {
            tab(.chats) {
                NavigationStack {
                    ChatListContainerView()
                }
            }
            tab(.activity) {
                ActivityHubView(initialSegment: .notifications)
            }
            tab(.apps) {
                AppsView()
            }
            tab(.rewards) {
                RewardsLeaderboardView()
            }
            tab(.profile) {
                ProfileView()
            }
        }
    }

    private func tab(_ value: RootTab, @ViewBuilder content: () -> some View) -> some TabContent<RootTab> {
        Tab(value: value) {
            content()
        } label: {
            Label(value.title, systemImage: value.symbol(selected: selected == value))
                .labelStyle(.iconOnly)
        }
    }
}

/// The "+" flow's active sheet: choose Create/Join, then drill into
/// whichever one was picked.
private enum NewChatSheet: Identifiable {
    case choice, createCircle, joinGroup
    var id: Self { self }
}

/// Hosts HomescreenView and pushes the screens it can navigate to
/// (an individual chat, a group chat, or the "+" new-chat flow).
private struct ChatListContainerView: View {
    @State private var activeSheet: NewChatSheet?
    @State private var openConversation: ConversationID?
    @State private var conversations: [Conversation] = Conversation.sampleGroups
    @State private var createdGroups: [ConversationID: GroupConversation] = [:]

    var body: some View {
        HomescreenView(
            conversations: conversations,
            onOpenChat: { id in openConversation = id },
            onNewChat: { activeSheet = .choice }
        )
        .navigationDestination(item: $openConversation) { id in
            if id == Conversation.chottu.id {
                ChatView(onBack: { openConversation = nil })
            } else if let created = createdGroups[id] {
                GroupChatView(group: created, onBack: { openConversation = nil }, onLeave: { leaveGroup(id) })
            } else {
                GroupChatView(group: .lookup(id), onBack: { openConversation = nil }, onLeave: { leaveGroup(id) })
            }
        }
        .sheet(item: $activeSheet) { sheet in
            switch sheet {
            case .choice:
                NewChatChoiceSheetView(
                    onClose: { activeSheet = nil },
                    onCreateCircle: { activeSheet = .createCircle },
                    onJoinCircle: { activeSheet = .joinGroup }
                )
            case .createCircle:
                CreateCircleFlowView(
                    onCancel: { activeSheet = nil },
                    onCreated: { group in
                        createdGroups[group.id] = group
                        conversations.insert(
                            Conversation(
                                id: group.id.value,
                                name: group.displayName,
                                avatarImageName: "",
                                lastMessage: "You created this group",
                                timestamp: "Just now",
                                avatarEmoji: group.emoji,
                                avatarColor: group.color
                            ),
                            at: 0
                        )
                        activeSheet = nil
                        openConversation = group.id
                    }
                )
            case .joinGroup:
                JoinGroupSheetView(
                    onClose: { activeSheet = nil },
                    onJoin: { _, _ in activeSheet = nil }
                )
            }
        }
    }

    private func leaveGroup(_ id: ConversationID) {
        conversations.removeAll { $0.id == id }
        createdGroups.removeValue(forKey: id)
        openConversation = nil
    }
}

#Preview {
    RootTabView()
}
