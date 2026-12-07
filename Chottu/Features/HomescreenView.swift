import SwiftUI

/// Chat-list tab content (Figma node 555:26679 "Homescreen").
/// Hosted inside the root `TabView` so the floating Liquid Glass tab bar
/// comes from the system rather than being redrawn here.
struct HomescreenView: View {
    var conversations: [Conversation] = Conversation.sampleGroups
    var onOpenChat: (ConversationID) -> Void = { _ in }
    var onNewChat: () -> Void = {}

    @State private var searchText = ""
    @State private var filter: Filter = .all

    private enum Filter: Hashable {
        case all
        case groups
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                filterChips

                if filter == .all {
                    Button {
                        onOpenChat(Conversation.chottu.id)
                    } label: {
                        ConversationRow(conversation: .chottu)
                    }
                    .buttonStyle(.plain)

                    Divider()
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("GROUPS")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    VStack(spacing: 16) {
                        ForEach(conversations) { conversation in
                            Button {
                                onOpenChat(conversation.id)
                            } label: {
                                ConversationRow(conversation: conversation)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .padding(.top, 8)
        }
        .scrollEdgeEffectStyle(.soft, for: .bottom)
        .safeAreaInset(edge: .top) {
            searchBar
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.vertical, 8)
                .background(.bar)
        }
        .background(Color(.systemBackground))
        .navigationTitle("")
        .toolbar(.hidden, for: .navigationBar)
    }

    private var searchBar: some View {
        HStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("Search", text: $searchText)
            }
            .padding(.leading, 12)
            .padding(.trailing, 16)
            .frame(height: 48)
            .glassEffect(.regular, in: .capsule)

            Button(action: onNewChat) {
                Image(systemName: "plus")
                    .font(.body.weight(.semibold))
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.glass)
            .buttonBorderShape(.circle)
            .accessibilityLabel("New chat")
        }
    }

    private var filterChips: some View {
        HStack(spacing: 8) {
            Button("All") { filter = .all }
                .buttonStyle(.glassProminent)
                .tint(ChottuColor.accentBlue)
                .opacity(filter == .all ? 1 : 0.55)

            Button("Group \(conversations.count)") {
                filter = .groups
            }
            .buttonStyle(.glassProminent)
            .tint(ChottuColor.accentBlue)
            .opacity(filter == .groups ? 1 : 0.55)
        }
        .font(.subheadline.weight(.medium))
        .controlSize(.small)
    }
}

#Preview {
    HomescreenView()
}
