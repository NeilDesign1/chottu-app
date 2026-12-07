import SwiftUI

/// Shared "Coming soon" placeholder used by the MCPs/Skills/Mini-apps segments —
/// same illustration + copy pattern as the Figma design, just different body text.
struct ComingSoonView: View {
    let bodyText: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Coming soon")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color(.systemGray5), in: Capsule())

            VStack(spacing: 12) {
                Image("SuggestionsComingSoonIllustration")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

                Text(bodyText)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)
            }
            .padding(16)
            .frame(maxWidth: .infinity)
            .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    ComingSoonView(bodyText: "Skills are Coming Soon: ways of doing whole tasks that you can switch on for Chottu.")
        .padding()
}
