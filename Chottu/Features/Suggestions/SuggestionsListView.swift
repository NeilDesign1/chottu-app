import SwiftUI

/// Figma "Suggestions" / "Suggestions clicked" / "Suggestions coming soon".
/// Meant to be hosted as one segment of the Activity screen's segmented
/// control (Notifications | Schedules | Suggestions) — this view only
/// renders the content area, not the segmented control or tab bar chrome.
struct SuggestionsListView: View {
    @State var suggestions: [Suggestion] = Suggestion.sample
    @State private var selected: Suggestion?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Ideas Chottu brings up from what it learns about you.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if suggestions.isEmpty {
                    comingSoonCard
                        .padding(.top, 14)
                } else {
                    VStack(spacing: 8) {
                        ForEach(suggestions) { suggestion in
                            SuggestionRow(suggestion: suggestion)
                                .contentShape(Rectangle())
                                .onTapGesture { selected = suggestion }
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        withAnimation {
                                            suggestions.removeAll { $0.id == suggestion.id }
                                        }
                                    } label: {
                                        Text("Clear")
                                    }
                                    .tint(Color(.systemGray4))
                                }
                        }
                    }
                }
            }
            .padding(.horizontal, ChottuMetrics.margin)
            .padding(.top, 16)
        }
        .scrollEdgeEffectStyle(.soft, for: .bottom)
        .sheet(item: $selected) { suggestion in
            SuggestionChatSheetView(suggestion: suggestion, onDismiss: { selected = nil })
        }
    }

    private var comingSoonCard: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Coming soon")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color(.systemGray5), in: Capsule())
                Spacer()
            }
            .padding(.bottom, 24)

            ZStack(alignment: .bottom) {
                RoundedRectangle(cornerRadius: 26)
                    .fill(Color(.systemGray6))
                    .frame(height: 284)

                Image("SuggestionsComingSoonIllustration")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 206, height: 220)
                    .padding(.bottom, 64)

                Text("Suggestions are coming soon: ideas Chottu brings you on its own, from what it knows you like.")
                    .font(.footnote)
                    .foregroundStyle(ChottuColor.inkSecondary)
                    .multilineTextAlignment(.center)
                    .frame(width: 280)
                    .padding(.bottom, 16)
            }
        }
    }
}

#Preview("Populated") {
    SuggestionsListView()
}

#Preview("Coming soon") {
    SuggestionsListView(suggestions: [])
}
