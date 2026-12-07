import SwiftUI

/// The "Join Circle" sheet (Figma node 578:9764, "Join Group" — the Sheet
/// overlay state) shown when someone opens a group invite link/code.
/// Present with `.sheet(isPresented:) { JoinGroupSheetView(...) }` —
/// SwiftUI supplies the grabber and sheet corner treatment natively, so this
/// view only needs to lay out its content.
struct JoinGroupSheetView: View {
    var onClose: () -> Void = {}
    var onJoin: (_ code: String, _ name: String) -> Void = { _, _ in }

    @State private var joinCode = ""
    @State private var displayName = ""
    @FocusState private var focusedField: Field?

    private enum Field { case code, name }

    private var isValid: Bool {
        !joinCode.trimmingCharacters(in: .whitespaces).isEmpty &&
        !displayName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Spacer()
                Text("Join Circle")
                    .font(.system(size: 17, weight: .semibold))
                Spacer()
            }
            .overlay(alignment: .trailing) {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(ChottuColor.ink)
                        .frame(width: 30, height: 30)
                }
                .buttonStyle(.glass)
                .clipShape(Circle())
                .accessibilityLabel("Close")
            }

            VStack(alignment: .leading, spacing: 20) {
                Text("Join Circle")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(ChottuColor.ink)

                labeledField(
                    label: "Join Code",
                    placeholder: "xx-xx-xx-xx",
                    text: $joinCode,
                    field: .code
                )
                .textInputAutocapitalization(.characters)
                .autocorrectionDisabled()

                labeledField(
                    label: "Your name in the circle",
                    placeholder: "Your name",
                    text: $displayName,
                    field: .name
                )
                .textInputAutocapitalization(.words)
            }
            .padding(16)
            .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

            Button {
                onJoin(joinCode, displayName)
            } label: {
                Text("Join")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.glassProminent)
            .tint(ChottuColor.accentBlue)
            .controlSize(.extraLarge)
            .disabled(!isValid)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .padding(.top, 20)
        .background(Color(.systemGroupedBackground))
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
        .presentationCornerRadius(ChottuMetrics.sheetTopRadius)
    }

    private func labeledField(label: String, placeholder: String, text: Binding<String>, field: Field) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.footnote)
                .foregroundStyle(.secondary)
            TextField(placeholder, text: text)
                .font(.system(size: 17))
                .focused($focusedField, equals: field)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(ChottuColor.fieldBackground, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }
}

#Preview {
    Color.clear
        .sheet(isPresented: .constant(true)) {
            JoinGroupSheetView()
        }
}
