import SwiftUI

/// Group settings screen (Figma node 576:3485 "Group Info"), pushed from
/// `GroupChatView`'s header tap.
struct GroupInfoView: View {
    let group: GroupConversation
    var onBack: () -> Void = {}
    var onCall: () -> Void = {}
    var onLeave: () -> Void = {}

    @State private var notificationsOn = true
    @State private var automationOn = true
    @State private var showClearChatConfirm = false
    @State private var showLeaveConfirm = false

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(spacing: 16) {
                    header
                    actionsRow
                    membersSection
                    settingsSection
                    favoritesAndDangerSection
                }
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.top, 90)
                .padding(.bottom, 32)
            }
            .scrollEdgeEffectStyle(.soft, for: .top)
            .background(Color(.systemGroupedBackground))

            topToolbar
        }
        .background(Color(.systemGroupedBackground))
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
        .confirmationDialog("Clear chat?", isPresented: $showClearChatConfirm, titleVisibility: .visible) {
            Button("Clear all messages", role: .destructive) {}
        }
        .confirmationDialog(
            "Leave \"\(group.displayName)\"?",
            isPresented: $showLeaveConfirm,
            titleVisibility: .visible
        ) {
            Button("Leave Group", role: .destructive, action: onLeave)
        } message: {
            Text("You won't be able to send or receive messages in this circle unless someone adds you back.")
        }
    }

    private var header: some View {
        VStack(spacing: 10) {
            GroupIconView(emoji: group.emoji, color: group.color, diameter: 60)
            VStack(spacing: 4) {
                Text(group.fullTitle)
                    .font(.system(size: 21, weight: .bold))
                Text(group.membersSubtitle)
                    .font(.system(size: 12.5))
                    .foregroundStyle(.secondary)
            }
            .multilineTextAlignment(.center)
        }
    }

    private var actionsRow: some View {
        HStack(spacing: 25) {
            infoAction(symbol: "bell", label: "Mute")
            infoAction(symbol: "magnifyingglass", label: "Search")
            infoAction(symbol: "photo", label: "Media")
        }
    }

    private func infoAction(symbol: String, label: String) -> some View {
        VStack(spacing: 6) {
            Image(systemName: symbol)
                .font(.system(size: 17))
                .frame(width: 52, height: 52)
                .background(Color(.tertiarySystemFill), in: Circle())
            Text(label)
                .font(.caption2)
        }
        .foregroundStyle(.primary)
    }

    private var membersSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionHeader("Members")
            VStack(spacing: 0) {
                ForEach(group.members, id: \.self) { name in
                    memberRow(name: name)
                    Divider().padding(.leading, 56)
                }
                actionRow(title: "Add members", systemImage: "person.badge.plus", tint: ChottuColor.accentBlue)
                Divider().padding(.leading, 56)
                actionRow(title: "Copy Invite Code", systemImage: "doc.on.doc", tint: ChottuColor.accentBlue)
            }
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))
        }
    }

    private func memberRow(name: String) -> some View {
        HStack(spacing: 8) {
            let sender = GroupSender(name: name, color: color(for: name))
            Circle()
                .fill(sender.color)
                .frame(width: 32, height: 32)
                .overlay(Text(sender.initial).font(.system(size: 13, weight: .bold)).foregroundStyle(.white))
            Text(name)
                .font(.body)
            Spacer()
            Text("Member")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .frame(height: 52)
    }

    private func actionRow(title: String, systemImage: String, tint: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 32, height: 32)
                .background(Color(.tertiarySystemFill), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            Text(title)
                .font(.body)
                .foregroundStyle(tint)
            Spacer()
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .frame(height: 52)
    }

    private var settingsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionHeader("Setting")
            VStack(spacing: 0) {
                toggleRow(title: "Notifications", systemImage: "bell", isOn: $notificationsOn)
                Divider().padding(.leading, 56)
                toggleRow(title: "Automation", systemImage: "gearshape.2", isOn: $automationOn)
            }
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))
        }
    }

    private func toggleRow(title: String, systemImage: String, isOn: Binding<Bool>) -> some View {
        HStack {
            Label(title, systemImage: systemImage)
            Spacer()
            Toggle("", isOn: isOn).labelsHidden()
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .frame(height: 52)
    }

    private var favoritesAndDangerSection: some View {
        VStack(spacing: 0) {
            Button {} label: {
                HStack { Text("Add to Favorites"); Spacer() }
                    .foregroundStyle(ChottuColor.accentBlue)
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .frame(height: 52)
            Divider().padding(.leading, ChottuMetrics.margin)

            Button { showClearChatConfirm = true } label: {
                HStack { Text("Clear chat"); Spacer() }
                    .foregroundStyle(ChottuColor.accentRed)
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .frame(height: 52)
            Divider().padding(.leading, ChottuMetrics.margin)

            Button { showLeaveConfirm = true } label: {
                HStack { Text("Leave group"); Spacer() }
                    .foregroundStyle(ChottuColor.accentRed)
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .frame(height: 52)
        }
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }

    private func sectionHeader(_ text: String) -> some View {
        Text(text.uppercased())
            .font(.system(size: 12.5, weight: .semibold))
            .foregroundStyle(.secondary)
            .tracking(0.3)
    }

    private func color(for name: String) -> Color {
        switch name {
        case "Priya": GroupSender.priya.color
        case "Rohan": GroupSender.rohan.color
        default: ChottuColor.accentBlue
        }
    }

    private var topToolbar: some View {
        HStack {
            GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back", action: onBack)
            Spacer()
            Text("Group Info")
                .font(.system(size: 17, weight: .semibold))
            Spacer()
            Color.clear.frame(width: 44, height: 44)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}

#Preview {
    NavigationStack {
        GroupInfoView(group: .weekendTrip)
    }
}
