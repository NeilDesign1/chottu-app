import SwiftUI

/// One segment of the bottom tab bar can land here on "Notifications" and
/// another on "Suggestions" (Figma shows separate bell/gift tab icons), but
/// both are really this same hub — see the Notifications/Schedules/Suggestions
/// forks' design-context findings. `initialSegment` lets the tab bar pick
/// which one is selected on first appearance.
enum ActivitySegment: String, CaseIterable, Identifiable {
    case notifications = "Notifications"
    case schedules = "Schedules"
    case suggestions = "Suggestions"

    var id: String { rawValue }
}

struct ActivityHubView: View {
    var initialSegment: ActivitySegment = .notifications

    @State private var segment: ActivitySegment
    private let unreadNotifications = AppNotification.sample.filter(\.isUnread).count

    init(initialSegment: ActivitySegment = .notifications) {
        self.initialSegment = initialSegment
        _segment = State(initialValue: initialSegment)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                ChottuSegmentedControl(
                    selection: $segment,
                    options: ActivitySegment.allCases,
                    label: \.rawValue,
                    badge: { $0 == .notifications ? unreadNotifications : nil }
                )
                .padding(.horizontal, ChottuMetrics.margin)

                Group {
                    switch segment {
                    case .notifications:
                        NotificationsListView()
                    case .schedules:
                        SchedulesListView()
                    case .suggestions:
                        SuggestionsListView()
                    }
                }
            }
            .background(Color(.systemBackground))
            .navigationTitle("")
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    ActivityHubView()
}

#Preview("Suggestions default") {
    ActivityHubView(initialSegment: .suggestions)
}
