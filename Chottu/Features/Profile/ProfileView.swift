import SwiftUI

/// Figma node 809:10602 ("Setting") — the Profile tab.
struct ProfileView: View {
    private let name = "Arjun Mehta"
    private let phone = "+91 98765 43210"

    @State private var showSignOutConfirm = false

    private var initials: String {
        let parts = name.split(separator: " ")
        return parts.prefix(2).compactMap(\.first).map(String.init).joined().uppercased()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header

                    VStack(alignment: .leading, spacing: 0) {
                        row(symbol: "person", title: "Your details")
                        Divider().padding(.leading, 52)
                        row(symbol: "globe", title: "Language")
                        Divider().padding(.leading, 52)
                        row(symbol: "paintpalette", title: "Appearance")
                        Divider().padding(.leading, 52)
                        row(symbol: "gearshape", title: "Settings")
                    }
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))

                    VStack(alignment: .leading, spacing: 0) {
                        row(symbol: "lock.shield", title: "Privacy Policy")
                        Divider().padding(.leading, 52)
                        row(symbol: "doc.text", title: "Terms")
                        Divider().padding(.leading, 52)
                        row(symbol: "globe", title: "Website", showsChevron: false)
                    }
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))

                    Button {
                        showSignOutConfirm = true
                    } label: {
                        Label("Sign out", systemImage: "rectangle.portrait.and.arrow.right")
                            .font(.body.weight(.semibold))
                            .foregroundStyle(ChottuColor.accentRed)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                    }
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 26, style: .continuous))
                }
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.top, 32)
                .padding(.bottom, 24)
            }
            .scrollEdgeEffectStyle(.soft, for: .bottom)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("")
            .toolbar(.hidden, for: .navigationBar)
            .confirmationDialog("Sign out of Chottu?", isPresented: $showSignOutConfirm, titleVisibility: .visible) {
                Button("Sign Out", role: .destructive) {}
            }
        }
    }

    private var header: some View {
        VStack(spacing: 10) {
            Circle()
                .fill(LinearGradient(colors: [.white, Color(white: 0.6)], startPoint: .top, endPoint: .bottom))
                .frame(width: 100, height: 100)
                .overlay(Circle().strokeBorder(Color(.separator)))
                .overlay(
                    Text(initials)
                        .font(.system(size: 42.5, weight: .bold))
                        .foregroundStyle(.black)
                )

            VStack(spacing: 4) {
                Text(name)
                    .font(.title2.weight(.bold))
                Text(phone)
                    .font(.caption)
                    .foregroundStyle(Color(.systemGray))
            }
        }
    }

    @ViewBuilder
    private func row(symbol: String, title: String, showsChevron: Bool = true) -> some View {
        let content = HStack(spacing: 8) {
            Image(systemName: symbol)
                .frame(width: 24)
            Text(title)
            Spacer()
            if showsChevron {
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
        }
        .foregroundStyle(.primary)
        .font(.body)
        .padding(.horizontal, ChottuMetrics.margin)
        .frame(height: 52)

        if showsChevron {
            NavigationLink {
                ProfileDetailPlaceholder(title: title)
            } label: {
                content
            }
            .buttonStyle(.plain)
        } else {
            content
        }
    }
}

/// No sub-screen designs exist yet for these rows — stand-in until designed.
private struct ProfileDetailPlaceholder: View {
    let title: String

    var body: some View {
        ContentUnavailableView(title, systemImage: "ellipsis.circle", description: Text("Coming soon."))
    }
}

#Preview {
    ProfileView()
}
