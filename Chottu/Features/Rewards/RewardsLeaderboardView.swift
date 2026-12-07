import SwiftUI

/// Figma node 810:14175 ("Leaderboard") — the Rewards / Leaderboard tab:
/// a podium of the top 3 friends, a time-range filter, and a ranked list.
struct RewardsLeaderboardView: View {
    private enum Segment: String, CaseIterable, Identifiable {
        case rewards = "Rewards"
        case leaderboard = "Leaderboard"
        var id: String { rawValue }
    }

    private enum TimeRange: String, CaseIterable, Identifiable {
        case thisWeek = "This week"
        case allTime = "All the time"
        var id: String { rawValue }
    }

    @State private var segment: Segment = .leaderboard
    @State private var timeRange: TimeRange = .thisWeek

    private var entries: [LeaderboardEntry] {
        timeRange == .thisWeek ? LeaderboardEntry.thisWeek : LeaderboardEntry.allTime
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                ChottuSegmentedControl(selection: $segment, options: Segment.allCases, label: \.rawValue)
                    .padding(.horizontal, ChottuMetrics.margin)

                ScrollView {
                    VStack(spacing: 32) {
                        switch segment {
                        case .leaderboard:
                            LeaderboardPodium()
                            leaderboardList
                        case .rewards:
                            ComingSoonRewards()
                        }
                    }
                    .padding(.horizontal, ChottuMetrics.margin)
                    .padding(.bottom, 24)
                }
                .scrollEdgeEffectStyle(.soft, for: .bottom)
            }
            .background(Color(.systemBackground))
            .navigationTitle("")
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var leaderboardList: some View {
        VStack(alignment: .leading, spacing: 16) {
            ChottuSegmentedControl(selection: $timeRange, options: TimeRange.allCases, label: \.rawValue, size: .small)

            VStack(spacing: 0) {
                ForEach(entries) { entry in
                    HStack(spacing: 8) {
                        Text("#\(entry.rank)")
                            .foregroundStyle(.secondary)
                        Text(entry.name)
                            .foregroundStyle(.primary)
                        Spacer()
                        Text("\(entry.friendCount) Friends")
                            .foregroundStyle(.secondary)
                    }
                    .font(.body)
                    .frame(height: 52)

                    if entry.id != entries.last?.id {
                        Divider()
                    }
                }
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))
        }
        .frame(maxWidth: .infinity)
    }

}

/// No Rewards-tab design exists yet — stand-in until it's designed.
private struct ComingSoonRewards: View {
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "gift.fill")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)
            Text("Rewards coming soon")
                .font(.headline)
            Text("Earn badges and perks for using Chottu with your circles.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 80)
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    RewardsLeaderboardView()
}
