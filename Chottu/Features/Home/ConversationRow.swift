import SwiftUI

struct ConversationRow: View {
    let conversation: Conversation

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            avatar

            VStack(alignment: .leading, spacing: 3) {
                HStack {
                    Text(conversation.name)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(.primary)
                    Spacer()
                    Text(conversation.timestamp)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                Text(conversation.lastMessage)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 8)
        .overlay(alignment: .topTrailing) {
            if let unreadCount = conversation.unreadCount {
                Text("\(unreadCount)")
                    .font(.system(size: 10.5, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 20, height: 20)
                    .background(Color(.systemRed), in: Circle())
                    .offset(y: 25)
            }
        }
    }

    @ViewBuilder
    private var avatar: some View {
        if let emoji = conversation.avatarEmoji, let color = conversation.avatarColor {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(color)
                .frame(width: 50, height: 50)
                .overlay(Text(emoji).font(.system(size: 24)))
        } else {
            Image(conversation.avatarImageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }
}

#Preview {
    VStack {
        ConversationRow(conversation: .chottu)
        ConversationRow(conversation: Conversation.sampleGroups[0])
    }
    .padding()
}
