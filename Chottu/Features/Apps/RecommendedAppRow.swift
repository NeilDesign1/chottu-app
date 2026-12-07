import SwiftUI

/// Matches the Figma "Top Recommend Apps" row: a 50x50 icon, name/subtitle, and
/// a light "Get" pill button.
struct RecommendedAppRow: View {
    let app: RecommendedApp
    var onGet: () -> Void

    var body: some View {
        HStack(spacing: 8) {
            icon
            VStack(alignment: .leading, spacing: 1) {
                Text(app.name)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.primary)
                Text(app.subtitle)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Button("Get", action: onGet)
                .font(.subheadline.weight(.semibold))
                .buttonStyle(.glass)
                .buttonBorderShape(.capsule)
        }
        .padding(.vertical, 8)
    }

    @ViewBuilder private var icon: some View {
        if let logoAsset = app.logoAsset {
            Image(logoAsset)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(app.tintBackground == nil ? 0 : 12)
                .frame(width: 50, height: 50)
                .background(app.tintBackground ?? .clear)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        } else {
            Image("BlinkitIcon")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
    }
}

#Preview {
    VStack {
        ForEach(RecommendedApp.samples) { app in
            RecommendedAppRow(app: app) {}
            Divider()
        }
    }
    .padding()
}
