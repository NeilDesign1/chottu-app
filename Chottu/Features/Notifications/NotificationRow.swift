import SwiftUI

/// The "Action Group" glass card from the Figma Notification/Schedules/Suggestions
/// hub screens — reused as-is for notification rows.
struct NotificationRow: View {
    let notification: AppNotification

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(notification.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(notification.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 8)
            VStack(alignment: .trailing, spacing: 4) {
                if notification.isUnread {
                    Circle()
                        .fill(ChottuColor.accentRed)
                        .frame(width: 12, height: 12)
                }
                Text(notification.timeAgo)
                    .font(.footnote)
                    .foregroundStyle(Color(.systemGray))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }
}

#Preview {
    VStack(spacing: 8) {
        ForEach(AppNotification.sample) { NotificationRow(notification: $0) }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
