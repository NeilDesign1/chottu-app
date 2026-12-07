import SwiftUI

/// Matches the Figma "Installed Apps" card: a 250x200 background photo with a
/// bottom gradient scrim, the app's logo + status text, and a glass "Manage" pill.
struct InstalledAppCard: View {
    let app: InstalledApp
    var onManage: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            Image(app.cardBackground)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 250, height: 200)
                .clipped()
            LinearGradient(colors: [.clear, .black], startPoint: .top, endPoint: .bottom)
                .frame(width: 250, height: 200)

            HStack(spacing: 4) {
                logo
                VStack(alignment: .leading, spacing: 2) {
                    Text(app.name)
                        .font(.caption.weight(.semibold))
                    Text(app.statusText)
                        .font(.caption2)
                }
                .foregroundStyle(.white)

                Spacer(minLength: 4)

                Button(action: onManage) {
                    Text("Manage")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.28), in: Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(12)
        }
        .frame(width: 250, height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    @ViewBuilder private var logo: some View {
        Image(app.logoAsset)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: 36, height: 36)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

#Preview {
    HStack {
        InstalledAppCard(app: .zomato) {}
        InstalledAppCard(app: .uber) {}
    }
    .padding()
}
