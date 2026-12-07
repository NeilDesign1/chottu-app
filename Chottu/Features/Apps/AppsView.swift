import SwiftUI

/// The "Apps" tab — a 4-segment picker (Apps / MCPs / Skills / Mini-apps) over
/// Installed Apps + Top Recommended Apps, matching Figma nodes 713:6436 / 749:8581.
/// MCPs/Skills/Mini-apps all render the same "Coming soon" placeholder pattern
/// seen in the design (only copy differs).
struct AppsView: View {
    var onOpenApp: (RecommendedApp) -> Void = { _ in }

    @State private var segment: AppsSegment = .apps
    @State private var managingApp: InstalledApp?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ChottuSegmentedControl(selection: $segment, options: AppsSegment.allCases, label: \.rawValue)

                    Text("Chottu can use these for you when you ask.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    switch segment {
                    case .apps:
                        appsContent
                    case .mcps:
                        ComingSoonView(bodyText: "MCPs are Coming Soon: connectors that give Chottu access to more of your tools.")
                    case .skills:
                        ComingSoonView(bodyText: "Skills are Coming Soon: ways of doing whole tasks that you can switch on for Chottu.")
                    case .miniApps:
                        ComingSoonView(bodyText: "Mini-apps are Coming Soon: small tools Chottu opens right in the chat.")
                    }
                }
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.top, 8)
            }
            .scrollEdgeEffectStyle(.soft, for: .bottom)
            .background(Color(.systemBackground))
            .navigationTitle("Apps")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
            .sheet(item: $managingApp) { app in
                ManageAppView(app: app)
            }
        }
    }

    private var appsContent: some View {
        VStack(alignment: .leading, spacing: 32) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Installed Apps")
                    .font(.headline)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        InstalledAppCard(app: .zomato) { managingApp = .zomato }
                        InstalledAppCard(app: .uber) { managingApp = .uber }
                    }
                }
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("Top Recommend Apps")
                    .font(.title2.weight(.bold))

                VStack(spacing: 6) {
                    ForEach(Array(RecommendedApp.samples.enumerated()), id: \.element.id) { index, app in
                        RecommendedAppRow(app: app) { onOpenApp(app) }
                        if index < RecommendedApp.samples.count - 1 {
                            Divider()
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    AppsView()
}
