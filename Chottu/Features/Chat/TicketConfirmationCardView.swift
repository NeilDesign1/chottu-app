import SwiftUI

/// Figma node 578:6219 — the dark "you're all set" ticket confirmation card
/// with a QR code, visually distinct from the light checkout-style cards.
struct TicketConfirmationCardView: View {
    let card: TicketConfirmationCard
    var onAddToWallet: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(card.title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.white)
                Text(card.subtitle)
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.6))
            }

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("SHOWTIME")
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.5))
                    Text(card.showtimeLabel)
                        .font(.system(size: 12.5, weight: .semibold))
                        .foregroundStyle(.white)
                }
                Spacer()
                VStack(alignment: .leading, spacing: 3) {
                    Text("SEATS")
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.5))
                    Text(card.seatsLabel)
                        .font(.system(size: 12.5, weight: .semibold))
                        .foregroundStyle(.white)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("BOOKING ID")
                    .font(.system(size: 9, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.5))
                Text(card.bookingID)
                    .font(.system(size: 12.5, weight: .semibold))
                    .foregroundStyle(.white)
            }

            Image(systemName: "qrcode")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.white)
                .frame(width: 84, height: 84)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)

            Button(action: onAddToWallet) {
                Text("Add to Wallet")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 46)
                    .background(ChottuColor.accentBlue, in: RoundedRectangle(cornerRadius: 23, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(ChottuColor.ink)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    TicketConfirmationCardView(
        card: TicketConfirmationCard(
            title: "THE LAST HORIZON",
            subtitle: "PVR Icon, Phoenix Mall · IMAX 2D",
            showtimeLabel: "Today, 7:40 PM",
            seatsLabel: "H4, H5 · Recliner",
            bookingID: "BMS-7X29K4"
        )
    )
    .padding()
}
