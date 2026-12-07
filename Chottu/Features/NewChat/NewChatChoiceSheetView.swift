import SwiftUI

/// The "+" sheet from Homescreen (Figma node 555:26781, "New Chat"):
/// Create Circle / Join Circle.
struct NewChatChoiceSheetView: View {
    var onClose: () -> Void = {}
    var onCreateCircle: () -> Void = {}
    var onJoinCircle: () -> Void = {}

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Spacer()
                Text("New Chat")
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

            VStack(spacing: 0) {
                choiceRow(symbol: "person.badge.plus", title: "Create Circle", action: onCreateCircle)
                Divider().padding(.leading, 52)
                choiceRow(symbol: "person.2", title: "Join Circle", action: onJoinCircle)
            }
            .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

            Spacer(minLength: 0)
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .padding(.top, 20)
        .background(Color(.systemGroupedBackground))
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
        .presentationCornerRadius(ChottuMetrics.sheetTopRadius)
    }

    private func choiceRow(symbol: String, title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.system(size: 17))
                    .frame(width: 24)
                Text(title)
                    .font(.body)
                Spacer()
            }
            .foregroundStyle(.primary)
            .padding(.horizontal, 16)
            .frame(height: 52)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    Color.clear
        .sheet(isPresented: .constant(true)) {
            NewChatChoiceSheetView()
        }
}
