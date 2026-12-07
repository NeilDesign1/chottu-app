import SwiftUI

/// Figma node 578:6219 — movie discovery + ticket booking conversation.
struct MovieOptionsCardView: View {
    let card: MovieOptionsCard

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Trending near you")
                .font(.system(size: 14, weight: .semibold))

            ForEach(card.options) { option in
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 10) {
                        Circle()
                            .fill(Color(.systemGray5))
                            .frame(width: 32, height: 32)
                            .overlay(
                                Image(systemName: "play.fill")
                                    .font(.system(size: 11))
                                    .foregroundStyle(.primary)
                            )
                        VStack(alignment: .leading, spacing: 2) {
                            Text(option.title)
                                .font(.system(size: 13.5, weight: .semibold))
                            Text("★ \(option.rating, specifier: "%.1f")  \(option.genre)")
                                .font(.system(size: 11))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if option.isTrending {
                            Text("IMAX")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundStyle(.secondary)
                        }
                    }
                    if option.isTrending {
                        Text("TRENDING #1")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(ChottuColor.accentOrange, in: Capsule())
                        Text("Trending #1 · playing near you")
                            .font(.system(size: 10.5))
                            .foregroundStyle(.tertiary)
                    }
                }
                .padding(10)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }

            Text("Tap one, or tell me which")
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

struct TicketBookingCardView: View {
    let card: TicketBookingCard
    var onApprove: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "ticket.fill")
                    .font(.system(size: 16))
                    .frame(width: 20, height: 20)
                VStack(alignment: .leading, spacing: 6) {
                    Text("Booking · Chottu wants to book tickets on \(card.merchantName).com")
                        .font(.system(size: 14, weight: .semibold))
                    Text("Verify the show, seats and price before approving.")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(card.merchantName)
                        .font(.system(size: 11, weight: .bold))
                    Spacer()
                    HStack(spacing: 3) {
                        Image(systemName: "mappin")
                        Text(card.locationLabel)
                    }
                    .font(.system(size: 10))
                    .foregroundStyle(.secondary)
                }
                Divider()

                HStack(alignment: .top, spacing: 10) {
                    Circle()
                        .fill(Color(.systemGray5))
                        .frame(width: 36, height: 36)
                        .overlay(Image(systemName: "play.fill").font(.system(size: 12)))
                    VStack(alignment: .leading, spacing: 3) {
                        Text(card.movieTitle)
                            .font(.system(size: 13.5, weight: .bold))
                        Text("★ \(card.rating, specifier: "%.1f")/5 · \(card.genre)")
                            .font(.system(size: 10.5))
                            .foregroundStyle(.secondary)
                        Text("📍 \(card.theaterName), \(card.theaterLocation)")
                            .font(.system(size: 10.5))
                            .foregroundStyle(.secondary)
                        Text(card.format)
                            .font(.system(size: 9, weight: .bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color(.systemGray5), in: RoundedRectangle(cornerRadius: 4))
                    }
                }

                Divider()

                Text("SHOWTIME")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.secondary)
                HStack(spacing: 8) {
                    ForEach(card.showtimes, id: \.self) { time in
                        let isSelected = time == card.selectedShowtime
                        Text(time)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(isSelected ? .white : .primary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(isSelected ? ChottuColor.ink : Color(.systemBackground))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .strokeBorder(isSelected ? Color.clear : Color(.separator))
                            )
                    }
                }

                Text("SEATS · RECLINER")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .padding(.top, 4)
                seatGrid
                Text(card.seatSummary)
                    .font(.system(size: 11.5, weight: .semibold))
            }
            .padding(12)
            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            Divider()

            HStack {
                Text("Tickets (\(card.ticketCount))")
                Spacer()
                Text(card.ticketPrice, format: .currency(code: "USD"))
            }
            .font(.system(size: 13))

            HStack {
                Text("Convenience fee")
                Spacer()
                Text(card.convenienceFee, format: .currency(code: "USD"))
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
                Text("Credit Card •••• \(card.paymentLast4)")
                    .font(.system(size: 14, weight: .semibold))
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
                Text("Approve & Pay \(card.estimatedTotal, format: .currency(code: "USD"))")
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

    private var seatGrid: some View {
        VStack(alignment: .leading, spacing: 5) {
            ForEach(card.seatRows, id: \.self) { row in
                HStack(spacing: 5) {
                    ForEach(1...card.seatsPerRow, id: \.self) { column in
                        let seatID = "\(row)\(column)"
                        let isSelected = card.selectedSeats.contains(seatID)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(isSelected ? ChottuColor.accentBlue : Color(.systemBackground))
                            .frame(width: 18, height: 18)
                            .overlay(
                                RoundedRectangle(cornerRadius: 4)
                                    .strokeBorder(isSelected ? Color.clear : Color(.separator))
                            )
                    }
                }
            }
        }
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 12) {
            ForEach(ChatItem.ticketBookingSample) { item in
                switch item {
                case .movieOptionsCard(_, let card): MovieOptionsCardView(card: card)
                case .ticketBookingCard(_, let card): TicketBookingCardView(card: card)
                default: EmptyView()
                }
            }
        }
        .padding()
    }
}
