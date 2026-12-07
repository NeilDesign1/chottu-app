import SwiftUI

/// Content for the "Schedules" segment of the Notifications/Schedules/Suggestions
/// tab (see Figma node 607:3382). This view is the body only — the segmented
/// control header and floating tab bar are shared chrome owned by whatever
/// screen hosts all three segments.
struct SchedulesListView: View {
    @State private var schedules: [Schedule] = Schedule.sample
    @State private var showCreateSchedule = false

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    Text("What Chottu does for you on a schedule. Switch any off.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    ForEach($schedules) { $schedule in
                        ScheduleRow(schedule: $schedule) {
                            schedules.removeAll { $0.id == schedule.id }
                        }
                    }
                }
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.top, 24)
            }
            .scrollEdgeEffectStyle(.soft, for: .bottom)

            Button { showCreateSchedule = true } label: {
                Image(systemName: "plus")
                    .font(.body.weight(.semibold))
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.glass)
            .buttonBorderShape(.circle)
            .accessibilityLabel("Create schedule")
            .padding(.trailing, ChottuMetrics.margin)
            .padding(.bottom, 16)
        }
        .background(Color(.systemBackground))
        .sheet(isPresented: $showCreateSchedule) {
            CreateScheduleSheetView(
                onCancel: { showCreateSchedule = false },
                onCreate: { instructions, repeatOption, time, notify in
                    schedules.insert(Schedule.from(instructions: instructions, repeatOption: repeatOption, time: time, notify: notify), at: 0)
                    showCreateSchedule = false
                }
            )
        }
    }
}

#Preview {
    SchedulesListView()
}
