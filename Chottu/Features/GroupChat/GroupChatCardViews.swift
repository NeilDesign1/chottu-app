import SwiftUI
import UIKit

/// "3 nights × $220/night / $660 total / ÷ 3 people  $220 each" card.
struct CostSplitCardView: View {
    let card: CostSplitCard

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(card.subtitle)
                .font(.footnote)
                .foregroundStyle(.secondary)
            Text(card.total)
                .font(.subheadline.weight(.bold))
            Divider()
            HStack {
                Text(card.splitLabel)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(card.perPerson)
                    .font(.footnote.weight(.bold))
            }
        }
        .padding(14)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(Color(.separator)))
    }
}

/// "Split payment · Cabin Airbnb" card with a per-person row + CTA button.
struct SplitPaymentCardView: View {
    let card: SplitPaymentCard
    var onRequestAll: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(card.title).font(.footnote.weight(.semibold))
                Text(card.subtitle).font(.caption2).foregroundStyle(.secondary)
            }
            Divider()
            VStack(spacing: 10) {
                ForEach(card.rows) { row in
                    HStack(spacing: 10) {
                        Circle()
                            .fill(row.sender.color)
                            .frame(width: 26, height: 26)
                            .overlay(Text(row.sender.initial).font(.system(size: 10.5, weight: .bold)).foregroundStyle(.white))
                        Text(row.sender.name)
                            .font(.subheadline.weight(.semibold))
                        Spacer()
                        Text(row.amount)
                            .font(.subheadline.weight(.bold))
                        Text(row.status.label)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(row.status.color)
                            .frame(width: 54, alignment: .trailing)
                    }
                }
            }
            Button(action: onRequestAll) {
                Text(card.ctaTitle)
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.glassProminent)
            .tint(ChottuColor.ink)
            .controlSize(.large)
        }
        .padding(14)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(Color(.separator)))
    }
}

/// "You created this group" system card shown at the top of a freshly
/// created circle's chat — group icon, member/invite summary, and
/// Add members / Copy invite code actions.
struct CreatedGroupCardView: View {
    let group: GroupConversation
    let memberCount: Int
    let inviteCount: Int
    var onAddMembers: () -> Void = {}

    @State private var didCopyCode = false

    var body: some View {
        VStack(spacing: 14) {
            GroupIconView(emoji: group.emoji, color: group.color, diameter: 60)

            VStack(spacing: 4) {
                Text("You created this group")
                    .font(.system(size: 15, weight: .semibold))
                Text("Group - \(memberCount) member\(memberCount == 1 ? "" : "s") and \(inviteCount) invite\(inviteCount == 1 ? "" : "s")")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 8) {
                Button(action: onAddMembers) {
                    Text("+ Add members")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glass)
                .controlSize(.large)

                Button {
                    UIPasteboard.general.string = group.id.value.uppercased()
                    didCopyCode = true
                } label: {
                    Label(didCopyCode ? "Code copied!" : "Copy invite code", systemImage: "doc.on.doc")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glass)
                .controlSize(.large)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }
}
