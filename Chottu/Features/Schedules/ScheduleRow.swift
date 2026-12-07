import SwiftUI

/// "Action Group" card from the Figma Schedules screen — title + body copy,
/// a trailing on/off toggle, and a swipe-to-reveal "Clear" action (the
/// "Schedules delete" state in the design).
struct ScheduleRow: View {
    @Binding var schedule: Schedule
    var onClear: () -> Void = {}

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            VStack(alignment: .leading, spacing: 8) {
                Text(schedule.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text("\(schedule.detail)\n\(schedule.scheduleSummary)")
                    .font(.subheadline)
                    .foregroundStyle(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Toggle("", isOn: $schedule.isOn)
                .labelsHidden()
                .tint(Color(.systemGreen))
        }
        .padding(16)
        .background(Color(.tertiarySystemFill), in: RoundedRectangle(cornerRadius: 26))
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button("Clear", action: onClear)
                .tint(Color(.tertiarySystemFill))
        }
    }
}
