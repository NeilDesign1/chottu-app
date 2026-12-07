import Foundation

struct LeaderboardEntry: Identifiable {
    let id = UUID()
    let rank: Int
    let name: String
    let friendCount: Int
}

extension LeaderboardEntry {
    static let thisWeek: [LeaderboardEntry] = [
        LeaderboardEntry(rank: 1, name: "Priya", friendCount: 8),
        LeaderboardEntry(rank: 2, name: "Rohan", friendCount: 6),
        LeaderboardEntry(rank: 3, name: "Steve", friendCount: 6),
        LeaderboardEntry(rank: 4, name: "Ket", friendCount: 5),
        LeaderboardEntry(rank: 5, name: "Leo", friendCount: 4),
        LeaderboardEntry(rank: 6, name: "Aaron", friendCount: 4),
        LeaderboardEntry(rank: 7, name: "Adam", friendCount: 3),
        LeaderboardEntry(rank: 8, name: "Aiden", friendCount: 2),
    ]

    static let allTime: [LeaderboardEntry] = [
        LeaderboardEntry(rank: 1, name: "Rohan", friendCount: 21),
        LeaderboardEntry(rank: 2, name: "Priya", friendCount: 19),
        LeaderboardEntry(rank: 3, name: "Aaron", friendCount: 14),
        LeaderboardEntry(rank: 4, name: "Steve", friendCount: 12),
        LeaderboardEntry(rank: 5, name: "Alice", friendCount: 11),
        LeaderboardEntry(rank: 6, name: "Ket", friendCount: 9),
        LeaderboardEntry(rank: 7, name: "Leo", friendCount: 7),
        LeaderboardEntry(rank: 8, name: "Adam", friendCount: 5),
    ]
}
