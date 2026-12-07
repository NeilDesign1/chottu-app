import SwiftUI

/// "Schedules Create" sheet (Figma node 607:3549) — a Large-detent sheet with
/// a top toolbar (xmark / title / prominent "Create") and a native grouped
/// list of Repeat / Time / Notify rows.
struct CreateScheduleSheetView: View {
    @State private var instructions = ""
    @State private var repeatOption = "Daily"
    @State private var time = Calendar.current.date(bySettingHour: 7, minute: 0, second: 0, of: .now) ?? .now
    @State private var notifyWhenItRuns = true

    var onCancel: () -> Void = {}
    var onCreate: (_ instructions: String, _ repeatOption: String, _ time: Date, _ notify: Bool) -> Void = { _, _, _, _ in }

    private let repeatOptions = ["Once", "Daily", "Weekdays", "Weekly"]

    var body: some View {
        NavigationStack {
            List {
                Section("What should Chottu Schedule do?") {
                    TextField("Every morning at 7:00 AM, send me a short weather summary for Mumbai — today's conditions, the high and low, and the chance of rain.", text: $instructions, axis: .vertical)
                        .font(.body)
                        .lineLimit(3...8)
                }

                Section("When") {
                    Picker("Repeat", selection: $repeatOption) {
                        ForEach(repeatOptions, id: \.self) { Text($0) }
                    }
                    DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute)
                }

                Section {
                    Toggle("Notify me when it runs", isOn: $notifyWhenItRuns)
                        .tint(Color(.systemGreen))
                } header: {
                    Text("Notifications")
                } footer: {
                    Text("Chottu will also post a summary in this chat when the schedule runs.")
                }
            }
            .navigationTitle("Create Schedule")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: onCancel) {
                        Image(systemName: "xmark")
                    }
                    .buttonStyle(.glass)
                    .buttonBorderShape(.circle)
                    .accessibilityLabel("Close")
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create") {
                        onCreate(instructions, repeatOption, time, notifyWhenItRuns)
                    }
                    .buttonStyle(.glassProminent)
                    .tint(ChottuColor.accentBlue)
                    .disabled(instructions.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    CreateScheduleSheetView()
}
