import SwiftUI

/// Drives the Create Circle wizard: pick contacts -> name the circle ->
/// create. Presented as a sheet from the "+" choice sheet.
struct CreateCircleFlowView: View {
    var onCancel: () -> Void = {}
    var onCreated: (_ group: GroupConversation) -> Void = { _ in }

    @State private var path: [[Contact]] = []

    var body: some View {
        NavigationStack(path: $path) {
            ContactPickerView(
                onBack: onCancel,
                onNext: { selected in path.append(selected) }
            )
            .navigationDestination(for: [Contact].self) { selected in
                CreateCircleDetailsView(
                    selectedContacts: selected,
                    onBack: { path.removeLast() },
                    onCreate: { name in
                        let group = GroupConversation.freshlyCreated(
                            name: name,
                            members: selected.map(\.name)
                        )
                        onCreated(group)
                    }
                )
            }
        }
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    CreateCircleFlowView()
}
