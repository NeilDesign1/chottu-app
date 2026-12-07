import SwiftUI

/// Figma "Action Group" — a glass card row (Fill + Shadow + Glass Effect, 26pt radius).
struct SuggestionRow: View {
    let suggestion: Suggestion

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(suggestion.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(suggestion.preview)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .trailing, spacing: 4) {
                if suggestion.isUnread {
                    Circle()
                        .fill(ChottuColor.accentRed)
                        .frame(width: 12, height: 12)
                }
                Text(suggestion.timeAgo)
                    .font(.footnote)
                    .foregroundStyle(Color(.systemGray))
            }
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 26))
    }
}

#Preview {
    VStack(spacing: 8) {
        ForEach(Suggestion.sample) { SuggestionRow(suggestion: $0) }
    }
    .padding()
}
