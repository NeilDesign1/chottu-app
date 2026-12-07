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
    var onCreate: () -> Void = {}

    private let repeatOptions = ["Once", "Daily", "Weekdays", "Weekly"]

    var body: some View {
        NavigationStack {
            List {
                Section("What should Chottu schedule do?") {
                    TextField("e.g. Every morning at 7 AM, send me a weather summary…", text: $instructions, axis: .vertical)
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
                    Button("Create", action: onCreate)
                        .buttonStyle(.glassProminent)
                        .disabled(instructions.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    CreateScheduleSheetView()
}
