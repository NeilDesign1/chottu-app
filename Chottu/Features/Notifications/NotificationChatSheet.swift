import SwiftUI

/// The "Ask Chottu to work on this notification" medium-detent sheet shown
/// when a notification row is tapped (Figma node 677:4545).
struct NotificationChatSheet: View {
    let notification: AppNotification
    var onClose: () -> Void = {}

    @State private var draftReply: String

    init(notification: AppNotification, onClose: @escaping () -> Void = {}) {
        self.notification = notification
        self.onClose = onClose
        _draftReply = State(initialValue: notification.reply)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack(spacing: 8) {
                    Image("ChottuAvatar")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 56, height: 56)
                        .clipShape(Circle())
                    Text("Chottu")
                        .font(.subheadline.weight(.semibold))
                }
                .padding(.top, 8)

                Text(chottuMessage)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))

                Spacer()

                HStack(spacing: 10) {
                    TextField("Reply to Chottu", text: $draftReply)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .glassEffect(.regular, in: Capsule())

                    Button {
                        draftReply = ""
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                    }
                    .buttonStyle(.glassProminent)
                    .buttonBorderShape(.circle)
                    .tint(ChottuColor.accentBlue)
                }
            }
            .padding(20)
            .navigationTitle("Ask Chottu to work on this notification")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        onClose()
                    } label: {
                        Image(systemName: "xmark")
                    }
                    .buttonStyle(.glass)
                    .buttonBorderShape(.circle)
                    .accessibilityLabel("Close")
                }
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }

    private var chottuMessage: String {
        "\(notification.detail) Let me know if you need any help with this!"
    }
}

#Preview {
    Color.clear.sheet(isPresented: .constant(true)) {
        NotificationChatSheet(notification: AppNotification.sample[1])
    }
}
