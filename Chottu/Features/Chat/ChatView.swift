import SwiftUI

struct ChatView: View {
    var onBack: () -> Void = {}
    var onCall: () -> Void = {}
    var items: [ChatItem] = ChatItem.sample

    @State private var draft: String = ""
    @FocusState private var isComposerFocused: Bool

    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(items) { item in
                        switch item {
                        case .bubble(_, let text, let sender):
                            Text(text)
                                .font(.system(size: 14.5))
                                .foregroundStyle(sender == .user ? .white : .primary)
                                .padding(14)
                                .background(
                                    sender == .user ? ChottuColor.accentBlue : Color(.secondarySystemBackground),
                                    in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                                )
                                .frame(maxWidth: 300, alignment: sender == .user ? .trailing : .leading)
                                .frame(maxWidth: .infinity, alignment: sender == .user ? .trailing : .leading)
                        case .checkoutCard(_, let card):
                            CheckoutCardView(card: card)
                                .frame(maxWidth: 334)
                        case .rideOptionsCard(_, let card):
                            RideOptionsCardView(card: card)
                                .frame(maxWidth: 334)
                        case .rideBookingCard(_, let card):
                            RideBookingCardView(card: card)
                                .frame(maxWidth: 334)
                        case .rideTrackingCard(_, let card):
                            RideTrackingCardView(card: card)
                                .frame(maxWidth: 334)
                        case .movieOptionsCard(_, let card):
                            MovieOptionsCardView(card: card)
                                .frame(maxWidth: 334)
                        case .ticketBookingCard(_, let card):
                            TicketBookingCardView(card: card)
                                .frame(maxWidth: 334)
                        case .ticketConfirmationCard(_, let card):
                            TicketConfirmationCardView(card: card)
                                .frame(maxWidth: 334)
                        case .statusPill(_, let text):
                            Label(text, systemImage: "checkmark.circle.fill")
                                .font(.system(size: 11.5, weight: .semibold))
                                .foregroundStyle(ChottuColor.accentGreen)
                                .frame(maxWidth: .infinity, alignment: .center)
                        case .timeDivider(_, let text):
                            Text(text)
                                .font(.system(size: 11))
                                .foregroundStyle(.tertiary)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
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
    }

    private var topToolbar: some View {
        HStack(alignment: .top) {
            GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back", action: onBack)
            Spacer()
            VStack(spacing: 6) {
                Image("ChottuAvatar")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 49, height: 49)
                    .clipShape(Circle())
                    .padding(5)
                    .glassEffect(.regular, in: Circle())
                Text("Chottu")
                    .font(.system(size: 13, weight: .semibold))
            }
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
    ChatView()
}

#Preview("Ride booking") {
    ChatView(items: ChatItem.rideBookingSample)
}

#Preview("Ticket booking") {
    ChatView(items: ChatItem.ticketBookingSample)
}

#Preview("Keyboard") {
    ChatView()
}
