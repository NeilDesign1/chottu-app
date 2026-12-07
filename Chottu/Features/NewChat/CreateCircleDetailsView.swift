import SwiftUI

/// Step 2 of Create Circle: name the circle and confirm members, then create.
struct CreateCircleDetailsView: View {
    let selectedContacts: [Contact]
    var onBack: () -> Void = {}
    var onCreate: (_ name: String) -> Void = { _ in }

    @State private var circleName = ""

    private var isValid: Bool {
        !circleName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack {
                GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back", action: onBack)
                Spacer()
                Text("Create Circle")
                    .font(.system(size: 17, weight: .semibold))
                Spacer()
                Button("Create") { onCreate(circleName) }
                    .font(.body.weight(.semibold))
                    .foregroundStyle(isValid ? ChottuColor.accentBlue : Color.secondary)
                    .disabled(!isValid)
                    .fixedSize()
            }

            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(ChottuColor.fieldBackground)
                    .frame(width: 36, height: 36)
                    .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
                TextField("Circle Name", text: $circleName)
                    .font(.system(size: 17))
            }
            .padding(.horizontal, 12)
            .frame(height: 52)
            .background(ChottuColor.fieldBackground, in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 10) {
                Text("Members")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(selectedContacts) { contact in
                            VStack(spacing: 6) {
                                Circle()
                                    .fill(Color(.systemGray4))
                                    .frame(width: 48, height: 48)
                                    .overlay(Text(String(contact.name.prefix(1))).font(.system(size: 17, weight: .bold)).foregroundStyle(.secondary))
                                Text(contact.name)
                                    .font(.caption)
                                    .lineLimit(1)
                                    .frame(width: 52)
                            }
                        }
                    }
                }
            }

            Spacer()
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .padding(.top, 8)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationStack {
        CreateCircleDetailsView(selectedContacts: [Contact(name: "Steve"), Contact(name: "Ket")])
    }
}
