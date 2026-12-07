import SwiftUI

struct CheckoutCardView: View {
    let card: CheckoutCard
    var onAddToCart: () -> Void = {}
    var onReviewOrder: () -> Void = {}
    var onApprove: () -> Void = {}

    private var currencyFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.maximumFractionDigits = card.price.isWhole ? 0 : 2
        return formatter
    }

    private func format(_ value: Decimal) -> String {
        currencyFormatter.string(from: value as NSDecimalNumber) ?? "$\(value)"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            header
            productPanel
            Divider()
            paymentRow
            Divider()
            totalRow
            approveButton
        }
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color(.separator).opacity(0.4))
        )
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "cart.fill")
                .font(.system(size: 16))
                .foregroundStyle(.primary)
                .frame(width: 20, height: 20)
            VStack(alignment: .leading, spacing: 6) {
                Text("Checkout · Chottu wants to place an order at \(card.merchantSubdomain)")
                    .font(.system(size: 14, weight: .semibold))
                Text(card.disclaimer)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var productPanel: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(card.merchantName)
                    .font(.system(size: 11, weight: .bold))
                Spacer()
                Text("Cart (\(card.cartCount))")
                    .font(.system(size: 10))
                    .foregroundStyle(.tertiary)
            }
            Divider()

            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color(.systemGray4))
                        .frame(width: 100, height: 100)
                    Image(systemName: "photo")
                        .font(.system(size: 24))
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(card.productName)
                        .font(.system(size: 13, weight: .bold))
                    Text(card.productSubtitle)
                        .font(.system(size: 10))
                        .foregroundStyle(.secondary)
                    let filledStars = Int(card.rating.rounded())
                    HStack(spacing: 2) {
                        ForEach(0..<5, id: \.self) { index in
                            Image(systemName: index < filledStars ? "star.fill" : "star")
                        }
                        Text(" \(card.rating, specifier: "%.1f") (\(card.ratingCount))")
                    }
                    .font(.system(size: 10))
                    .foregroundStyle(Color(red: 0.72, green: 0.5, blue: 0.08))

                    HStack(spacing: 6) {
                        Text(format(card.price))
                            .font(.system(size: 14, weight: .bold))
                        Text(format(card.originalPrice))
                            .font(.system(size: 10.5))
                            .foregroundStyle(.tertiary)
                            .strikethrough()
                        Text("SAVE \(card.savePercent)%")
                            .font(.system(size: 7.5, weight: .bold))
                            .foregroundStyle(ChottuColor.accentGreen)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(ChottuColor.accentGreen.opacity(0.15), in: Capsule())
                    }

                    HStack(spacing: 6) {
                        ForEach(card.swatchColors, id: \.self) { hex in
                            Circle()
                                .fill(Color(hex: hex))
                                .frame(width: 14, height: 14)
                        }
                    }
                    .padding(.top, 2)

                    HStack(spacing: 6) {
                        ForEach(0..<3, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 6)
                                .strokeBorder(Color(.separator))
                                .frame(width: 28, height: 28)
                        }
                    }

                    Button(action: onAddToCart) {
                        Text("ADD TO CART")
                            .font(.system(size: 10.5, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 140, height: 30)
                            .background(ChottuColor.ink, in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 4)

                    Button(action: onReviewOrder) {
                        HStack(spacing: 4) {
                            Circle()
                                .fill(ChottuColor.accentGreen.opacity(0.7))
                                .frame(width: 18, height: 18)
                                .overlay(Text("N").font(.system(size: 10, weight: .bold)).foregroundStyle(.white))
                            Text("Review order")
                                .font(.system(size: 10.5, weight: .semibold))
                                .foregroundStyle(.primary)
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 9, weight: .semibold))
                                .foregroundStyle(.secondary)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(12)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var paymentRow: some View {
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
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.tertiary)
        }
    }

    private var totalRow: some View {
        HStack {
            Text("Estimated total")
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
            Spacer()
            Text(format(card.estimatedTotal))
                .font(.system(size: 17, weight: .bold))
        }
    }

    private var approveButton: some View {
        Button(action: onApprove) {
            Text("Approve & Pay \(format(card.estimatedTotal))")
                .font(.system(size: 15.5, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(ChottuColor.ink, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private extension Decimal {
    var isWhole: Bool { self == self.rounded() }
}

private extension Decimal {
    func rounded() -> Decimal {
        var result = Decimal()
        var mutableSelf = self
        NSDecimalRound(&result, &mutableSelf, 0, .plain)
        return result
    }
}

private extension Color {
    init(hex: String) {
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    ScrollView {
        CheckoutCardView(card: ChatItem.sample.compactMap {
            if case .checkoutCard(_, let card) = $0 { return card }
            return nil
        }.first!)
        .padding()
    }
}
