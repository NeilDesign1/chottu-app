import SwiftUI

/// Figma node 578:5896 — "Book me a cab" conversation: ride picker, the
/// approve-to-book checkout card (sibling of CheckoutCardView's style), and
/// the live driver-tracking card.
struct RideOptionsCardView: View {
    let card: RideOptionsCard

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Ride options near you")
                .font(.system(size: 14, weight: .semibold))
            HStack(spacing: 4) {
                Image(systemName: "smallcircle.filled.circle")
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
                Text("\(card.originLabel) → \(card.destinationLabel)")
                    .font(.system(size: 11.5))
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 8) {
                ForEach(card.options) { option in
                    let isSelected = option.name == card.selectedOptionName
                    VStack(spacing: 6) {
                        Text(option.name)
                            .font(.system(size: 12.5, weight: .semibold))
                        Text(option.price, format: .currency(code: "USD"))
                            .font(.system(size: 11))
                    }
                    .foregroundStyle(isSelected ? .white : .primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(isSelected ? ChottuColor.ink : Color(.systemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(isSelected ? Color.clear : Color(.separator))
                    )
                }
            }

            Text("Tap a ride, or just tell me which one")
                .font(.system(size: 11))
                .foregroundStyle(.tertiary)
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color(.separator).opacity(0.4))
        )
    }
}

struct RideBookingCardView: View {
    let card: RideBookingCard
    var onApprove: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "car.fill")
                    .font(.system(size: 16))
                    .frame(width: 20, height: 20)
                VStack(alignment: .leading, spacing: 6) {
                    Text("Ride · Chottu wants to book a ride on uber.com")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Verify the pickup, drop-off and fare before approving.")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("\(card.rideName) · \(card.etaMinutes) min away")
                    .font(.system(size: 13, weight: .semibold))
                Text("\(card.originLabel) → \(card.destinationLabel)")
                    .font(.system(size: 11.5))
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            HStack {
                Text("Trip fare (\(card.rideName))")
                Spacer()
                Text(card.tripFare, format: .currency(code: "USD"))
            }
            .font(.system(size: 13))

            HStack {
                Text("Booking fee")
                Spacer()
                Text(card.bookingFee, format: .currency(code: "USD"))
            }
            .font(.system(size: 13))
            .foregroundStyle(.secondary)

            Divider()

            HStack(spacing: 10) {
                Text("VISA")
                    .font(.system(size: 7, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 18)
                    .background(ChottuColor.ink, in: RoundedRectangle(cornerRadius: 3))
                VStack(alignment: .leading, spacing: 3) {
                    Text("Credit Card •••• \(card.paymentLast4)")
                        .font(.system(size: 14, weight: .semibold))
                    HStack(spacing: 4) {
                        Circle().fill(ChottuColor.accentGreen).frame(width: 8, height: 8)
                        Text("Pay with Link")
                            .font(.system(size: 11.5))
                            .foregroundStyle(.secondary)
                    }
                }
                Spacer()
            }

            Divider()

            HStack {
                Text("Estimated total")
                    .font(.system(size: 13))
                    .foregroundStyle(.secondary)
                Spacer()
                Text(card.estimatedTotal, format: .currency(code: "USD"))
                    .font(.system(size: 17, weight: .bold))
            }

            Button(action: onApprove) {
                Text("Approve & Book · \(card.estimatedTotal, format: .currency(code: "USD"))")
                    .font(.system(size: 15.5, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(ChottuColor.ink, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color(.separator).opacity(0.4))
        )
    }
}

/// Shared by ride ETA and (potentially) delivery ETA — a bold countdown with
/// a linear progress track, matching the design's "ARRIVING IN" pattern.
struct LiveETAProgressRow: View {
    let label: String
    let etaMinutes: Int
    let progress: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 10.5, weight: .semibold))
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
            Text("\(etaMinutes) min")
                .font(.system(size: 22, weight: .bold))
            ProgressView(value: progress)
                .tint(ChottuColor.ink)
        }
    }
}

struct RideTrackingCardView: View {
    let card: RideTrackingCard
    var onTrackLive: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Circle()
                    .fill(Color(.systemGray5))
                    .frame(width: 44, height: 44)
                    .overlay(Text(card.driverInitial).font(.system(size: 16, weight: .semibold)))
                VStack(alignment: .leading, spacing: 3) {
                    Text(card.driverName)
                        .font(.system(size: 15, weight: .semibold))
                    Text("★ \(card.rating, specifier: "%.1f") · \(card.carDescription)")
                        .font(.system(size: 11.5))
                        .foregroundStyle(.secondary)
                    Text(card.plate)
                        .font(.system(size: 11.5))
                        .foregroundStyle(.tertiary)
                }
                Spacer()
            }

            Divider()

            LiveETAProgressRow(label: "Arriving in", etaMinutes: card.etaMinutes, progress: card.progress)

            Button(action: onTrackLive) {
                HStack {
                    Text("Track live")
                        .font(.system(size: 13.5, weight: .semibold))
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 12, weight: .semibold))
                }
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color(.separator).opacity(0.4))
        )
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 12) {
            ForEach(ChatItem.rideBookingSample) { item in
                switch item {
                case .rideOptionsCard(_, let card): RideOptionsCardView(card: card)
                case .rideBookingCard(_, let card): RideBookingCardView(card: card)
                case .rideTrackingCard(_, let card): RideTrackingCardView(card: card)
                default: EmptyView()
                }
            }
        }
        .padding()
    }
}
