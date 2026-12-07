import SwiftUI

/// Content for the "Notifications" segment of the shared Notifications /
/// Schedules / Suggestions hub (Figma nodes 607:3277, 677:4545, 607:5439).
/// Intentionally does NOT render the top segmented control or bottom tab
/// bar — those are shared chrome owned by the hub container that embeds
/// this view alongside the Schedules/Suggestions segments.
struct NotificationsListView: View {
    @State private var notifications = AppNotification.sample
    @State private var selected: AppNotification?

    var body: some View {
        List {
            Section {
                Text("What Chottu want you to know, newest first")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 0, leading: ChottuMetrics.margin, bottom: 0, trailing: ChottuMetrics.margin))

                ForEach(notifications) { notification in
                    NotificationRow(notification: notification)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 0, leading: ChottuMetrics.margin, bottom: 8, trailing: ChottuMetrics.margin))
                        .contentShape(Rectangle())
                        .onTapGesture { selected = notification }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button("Clear") {
                                withAnimation { notifications.removeAll { $0.id == notification.id } }
                            }
                            .tint(Color(.systemGray4))
                        }
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollEdgeEffectStyle(.soft, for: .bottom)
        .sheet(item: $selected) { notification in
            NotificationChatSheet(notification: notification) { selected = nil }
        }
    }
}

#Preview {
    NotificationsListView()
}
