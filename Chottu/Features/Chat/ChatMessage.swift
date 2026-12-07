import Foundation

enum BubbleSender {
    case user
    case assistant
}

enum ChatItem: Identifiable {
    case bubble(id: String, text: String, sender: BubbleSender)
    case checkoutCard(id: String, card: CheckoutCard)
    case rideOptionsCard(id: String, card: RideOptionsCard)
    case rideBookingCard(id: String, card: RideBookingCard)
    case rideTrackingCard(id: String, card: RideTrackingCard)
    case movieOptionsCard(id: String, card: MovieOptionsCard)
    case ticketBookingCard(id: String, card: TicketBookingCard)
    case ticketConfirmationCard(id: String, card: TicketConfirmationCard)
    case statusPill(id: String, text: String)
    case timeDivider(id: String, text: String)

    var id: String {
        switch self {
        case .bubble(let id, _, _): id
        case .checkoutCard(let id, _): id
        case .rideOptionsCard(let id, _): id
        case .rideBookingCard(let id, _): id
        case .rideTrackingCard(let id, _): id
        case .movieOptionsCard(let id, _): id
        case .ticketBookingCard(let id, _): id
        case .ticketConfirmationCard(let id, _): id
        case .statusPill(let id, _): id
        case .timeDivider(let id, _): id
        }
    }
}

struct CheckoutCard {
    let merchantName: String
    let merchantSubdomain: String
    let disclaimer: String
    let cartCount: Int
    let productName: String
    let productSubtitle: String
    let rating: Double
    let ratingCount: Int
    let price: Decimal
    let originalPrice: Decimal
    let savePercent: Int
    let swatchColors: [String]
    let paymentLast4: String
    let estimatedTotal: Decimal
}

// MARK: - Ride booking (Figma node 578:5896)

struct RideOption: Identifiable {
    let id = UUID()
    let name: String
    let price: Decimal
}

struct RideOptionsCard {
    let originLabel: String
    let destinationLabel: String
    let options: [RideOption]
    let selectedOptionName: String
}

struct RideBookingCard {
    let rideName: String
    let etaMinutes: Int
    let originLabel: String
    let destinationLabel: String
    let tripFare: Decimal
    let bookingFee: Decimal
    let paymentLast4: String
    let estimatedTotal: Decimal
}

struct RideTrackingCard {
    let driverInitial: String
    let driverName: String
    let rating: Double
    let carDescription: String
    let plate: String
    let etaMinutes: Int
    let progress: Double
}

// MARK: - Ticket booking (Figma node 578:6219)

struct MovieOption: Identifiable {
    let id = UUID()
    let title: String
    let rating: Double
    let genre: String
    let isTrending: Bool
}

struct MovieOptionsCard {
    let options: [MovieOption]
}

struct TicketBookingCard {
    let merchantName: String
    let locationLabel: String
    let movieTitle: String
    let rating: Double
    let genre: String
    let theaterName: String
    let theaterLocation: String
    let format: String
    let showtimes: [String]
    let selectedShowtime: String
    let seatRows: [String]
    let seatsPerRow: Int
    let selectedSeats: Set<String>
    let seatSummary: String
    let ticketCount: Int
    let ticketPrice: Decimal
    let convenienceFee: Decimal
    let paymentLast4: String
    let estimatedTotal: Decimal
}

struct TicketConfirmationCard {
    let title: String
    let subtitle: String
    let showtimeLabel: String
    let seatsLabel: String
    let bookingID: String
}

extension ChatItem {
    static let sample: [ChatItem] = [
        .bubble(
            id: "msg-1",
            text: "Found a few travel strollers for Luca — perfect for your trip. The Glide Pro is $80 (these usually go for $320). Interested?",
            sender: .assistant
        ),
        .checkoutCard(
            id: "checkout-1",
            card: CheckoutCard(
                merchantName: "NovaCruise",
                merchantSubdomain: "novacruise.com",
                disclaimer: "Verify the details and terms of your order on the merchant website carefully before approving.",
                cartCount: 1,
                productName: "Glide Pro Stroller",
                productSubtitle: "Foldable Travel Stroller",
                rating: 4.8,
                ratingCount: 128,
                price: 80,
                originalPrice: 320,
                savePercent: 75,
                swatchColors: ["1B2340", "34C759", "D8C49A"],
                paymentLast4: "1234",
                estimatedTotal: 80
            )
        )
    ]

    /// Figma node 578:5896 — "Book me a cab" ride-booking conversation.
    static let rideBookingSample: [ChatItem] = [
        .bubble(id: "ride-msg-1", text: "Book me a cab", sender: .user),
        .bubble(id: "ride-msg-2", text: "Sure — where are you headed?", sender: .assistant),
        .bubble(id: "ride-msg-3", text: "Grand Central Station, need to be there by 10:15", sender: .user),
        .bubble(id: "ride-msg-4", text: "On it — checking ride options near you…", sender: .assistant),
        .rideOptionsCard(
            id: "ride-options-1",
            card: RideOptionsCard(
                originLabel: "Current Location",
                destinationLabel: "Grand Central Station",
                options: [
                    RideOption(name: "UberX", price: 18.40),
                    RideOption(name: "Comfort", price: 24.10),
                    RideOption(name: "UberXL", price: 31.00)
                ],
                selectedOptionName: "UberX"
            )
        ),
        .bubble(id: "ride-msg-5", text: "UberX works, book it", sender: .user),
        .rideBookingCard(
            id: "ride-booking-1",
            card: RideBookingCard(
                rideName: "UberX",
                etaMinutes: 4,
                originLabel: "Current Location",
                destinationLabel: "Grand Central Station",
                tripFare: 16.90,
                bookingFee: 1.50,
                paymentLast4: "1234",
                estimatedTotal: 18.40
            )
        ),
        .statusPill(id: "ride-status-1", text: "Approved · $18.40 · Just now"),
        .bubble(id: "ride-msg-6", text: "You're all set! 🚕 Rohan's on the way in a white Toyota Camry.", sender: .assistant),
        .rideTrackingCard(
            id: "ride-tracking-1",
            card: RideTrackingCard(
                driverInitial: "R",
                driverName: "Rohan K.",
                rating: 4.9,
                carDescription: "Toyota Camry · White",
                plate: "KA01 AB 1234",
                etaMinutes: 4,
                progress: 0.75
            )
        ),
        .timeDivider(id: "ride-divider-1", text: "4 minutes later"),
        .bubble(id: "ride-msg-7", text: "Quick update — your Uber is 3 min away now. Rohan's in a white Toyota Camry, plate KA01 AB 1234.", sender: .assistant)
    ]

    /// Figma node 578:6219 — movie ticket booking conversation.
    static let ticketBookingSample: [ChatItem] = [
        .bubble(id: "ticket-msg-1", text: "I'm bored, what should I do tonight?", sender: .user),
        .bubble(id: "ticket-msg-2", text: "How about catching a movie? A few great ones are playing near you tonight 🎬", sender: .assistant),
        .bubble(id: "ticket-msg-3", text: "Sure, what's good right now?", sender: .user),
        .bubble(id: "ticket-msg-4", text: "Here's what's trending near you…", sender: .assistant),
        .movieOptionsCard(
            id: "movie-options-1",
            card: MovieOptionsCard(options: [
                MovieOption(title: "The Last Horizon", rating: 4.2, genre: "Sci-Fi · Action", isTrending: true),
                MovieOption(title: "Midnight in Paris", rating: 4.5, genre: "Romance · Drama", isTrending: false),
                MovieOption(title: "Velocity", rating: 3.9, genre: "Action · Thriller", isTrending: false)
            ])
        ),
        .bubble(id: "ticket-msg-5", text: "Let's do The Last Horizon", sender: .user),
        .bubble(id: "ticket-msg-6", text: "Great pick! Finding showtimes and seats near you…", sender: .assistant),
        .ticketBookingCard(
            id: "ticket-booking-1",
            card: TicketBookingCard(
                merchantName: "bookmyshow",
                locationLabel: "Mumbai",
                movieTitle: "The Last Horizon",
                rating: 4.2,
                genre: "Sci-Fi · Action · 2h 18m",
                theaterName: "PVR Icon, Phoenix Mall",
                theaterLocation: "Lower Parel, Mumbai",
                format: "IMAX 2D",
                showtimes: ["4:10 PM", "7:40 PM", "10:30 PM"],
                selectedShowtime: "7:40 PM",
                seatRows: ["F", "G", "H"],
                seatsPerRow: 8,
                selectedSeats: ["H4", "H5"],
                seatSummary: "Seats H4, H5 · Recliner",
                ticketCount: 2,
                ticketPrice: 24.00,
                convenienceFee: 2.50,
                paymentLast4: "1234",
                estimatedTotal: 26.50
            )
        ),
        .statusPill(id: "ticket-status-1", text: "Approved · $26.50 · Just now"),
        .bubble(id: "ticket-msg-7", text: "You're all set! 🎫 Tickets booked for The Last Horizon.", sender: .assistant),
        .ticketConfirmationCard(
            id: "ticket-confirmation-1",
            card: TicketConfirmationCard(
                title: "THE LAST HORIZON",
                subtitle: "PVR Icon, Phoenix Mall · IMAX 2D",
                showtimeLabel: "Today, 7:40 PM",
                seatsLabel: "H4, H5 · Recliner",
                bookingID: "BMS-7X29K4"
            )
        ),
        .timeDivider(id: "ticket-divider-1", text: "6 hours later"),
        .bubble(id: "ticket-msg-8", text: "Reminder: The Last Horizon starts in 30 min at PVR Icon. Seats H4, H5 — here's your ticket 🎫", sender: .assistant)
    ]
}
