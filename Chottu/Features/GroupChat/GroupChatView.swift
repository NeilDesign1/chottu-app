import SwiftUI

/// Multi-sender group chat (Figma node 555:26290, "Weekend Trip"). Distinct
/// from the 1:1 `ChatView`: multiple human senders with colored names +
/// avatars, a tappable group header that pushes `GroupInfoView`, and the
/// same rich-card system (cost split / split payment) seeded per-sender.
struct GroupChatView: View {
    let group: GroupConversation
    var onBack: () -> Void = {}
    var onCall: () -> Void = {}
    var onLeave: () -> Void = {}

    @State private var draft: String = ""
    @State private var showInfo = false
    @FocusState private var isComposerFocused: Bool

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(group.items) { item in
                        row(for: item)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 110)
                .padding(.bottom, 24)
            }
            .scrollDismissesKeyboard(.interactively)
            .scrollEdgeEffectStyle(.soft, for: .top)
            .scrollEdgeEffectStyle(.soft, for: .bottom)
            .background(Color(.systemBackground))

            topToolbar
        }
        .safeAreaInset(edge: .bottom) {
            composer
                .padding(.horizontal, 8)
                .padding(.bottom, 6)
        }
        .background(Color(.systemBackground))
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .navigationDestination(isPresented: $showInfo) {
            GroupInfoView(group: group, onBack: { showInfo = false }, onLeave: onLeave)
        }
    }

    @ViewBuilder
    private func row(for item: GroupChatItem) -> some View {
        switch item.kind {
        case .systemNote(let text):
            Text(text)
                .font(.system(size: 10.5))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)

        case .dateDivider(let text):
            Text(text)
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(.tertiary)
                .frame(maxWidth: .infinity)

        case .footerNote(let text):
            Text(text)
                .font(.system(size: 10.5))
                .foregroundStyle(.secondary)
                .padding(.vertical, 8)
                .padding(.horizontal, 12)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                .frame(maxWidth: .infinity)

        case .message(let sender, let isCurrentUser, let text):
            messageRow(sender: sender, isCurrentUser: isCurrentUser) {
                Text(text)
                    .font(.system(size: 14))
                    .foregroundStyle(isCurrentUser ? .white : .primary)
                    .padding(14)
                    .background(
                        isCurrentUser ? ChottuColor.accentBlue : Color(.secondarySystemBackground),
                        in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                    )
            }

        case .costSplitCard(let sender, let card):
            messageRow(sender: sender, isCurrentUser: false, showsName: false) {
                CostSplitCardView(card: card)
            }

        case .splitPaymentCard(let sender, let card):
            messageRow(sender: sender, isCurrentUser: false, showsName: false) {
                SplitPaymentCardView(card: card)
            }

        case .createdGroupCard(let memberCount, let inviteCount):
            CreatedGroupCardView(group: group, memberCount: memberCount, inviteCount: inviteCount)
                .padding(.top, 8)
        }
    }

    @ViewBuilder
    private func messageRow<Content: View>(
        sender: GroupSender?,
        isCurrentUser: Bool,
        showsName: Bool = true,
        @ViewBuilder content: () -> Content
    ) -> some View {
        if isCurrentUser {
            HStack {
                Spacer(minLength: 60)
                content().frame(maxWidth: 300, alignment: .trailing)
            }
        } else {
            HStack(alignment: .top, spacing: 8) {
                Circle()
                    .fill(sender?.color ?? .gray)
                    .frame(width: 28, height: 28)
                    .overlay(Text(sender?.initial ?? "?").font(.system(size: 11, weight: .bold)).foregroundStyle(.white))

                VStack(alignment: .leading, spacing: 4) {
                    if showsName, let sender {
                        HStack(spacing: 6) {
                            Text(sender.name)
                                .font(.system(size: 11.5, weight: .bold))
                                .foregroundStyle(sender.color)
                            if sender.name == "Chottu" {
                                Text("AI")
                                    .font(.system(size: 8, weight: .bold))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(sender.color, in: Capsule())
                            }
                        }
                    }
                    content()
                }
                Spacer(minLength: 60)
            }
        }
    }

    private var topToolbar: some View {
        HStack(alignment: .top) {
            GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back", action: onBack)
            Spacer()
            Button { showInfo = true } label: {
                VStack(spacing: 6) {
                    GroupIconView(emoji: group.emoji, color: group.color)
                    Text(group.displayName)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.primary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color(.systemBackground).opacity(0.001), in: Capsule())
                }
            }
            .buttonStyle(.plain)
            Spacer()
            GlassIconButton(systemImage: "phone.fill", accessibilityLabel: "Call", action: onCall)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private var composer: some View {
        HStack(spacing: 6) {
            Image(systemName: "plus")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.primary)
            TextField("Message", text: $draft)
                .font(.system(size: 17))
                .focused($isComposerFocused)
            Image(systemName: "mic.fill")
                .font(.system(size: 17))
                .foregroundStyle(.primary)
        }
        .padding(.leading, 12)
        .padding(.trailing, 16)
        .frame(height: 48)
        .glassEffect(.regular, in: Capsule())
    }
}

#Preview {
    NavigationStack {
        GroupChatView(group: .weekendTrip)
    }
}
