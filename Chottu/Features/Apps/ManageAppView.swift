import SwiftUI

/// "Manage Zomato App" sheet (Figma node 749:8581's embedded sheet) — a native
/// Settings-style Form: account row, switch account, permission toggles,
/// open/privacy disclosure rows, and destructive account actions.
struct ManageAppView: View {
    let app: InstalledApp
    @Environment(\.dismiss) private var dismiss

    @State private var placeOrders = true
    @State private var viewHistory = true
    @State private var savedAddresses = true
    @State private var makePayments = true

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        Image(app.logoAsset)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        VStack(alignment: .leading, spacing: 2) {
                            Text(app.name)
                                .font(.body.weight(.semibold))
                            Text("Food delivery · Installed")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Account") {
                    HStack {
                        Text("neel@tinyhumans.ai")
                        Spacer()
                        Image(systemName: "checkmark")
                            .foregroundStyle(ChottuColor.accentBlue)
                    }
                    Button("Switch Account") {}
                }

                Section("Permissions") {
                    Toggle("Place & track orders", isOn: $placeOrders)
                    Toggle("View order history", isOn: $viewHistory)
                    Toggle("Access saved addresses", isOn: $savedAddresses)
                    Toggle("Make payments", isOn: $makePayments)
                }

                Section {
                    Button("Open \(app.name)") {}
                    Button("Privacy & data sharing") {}
                }

                Section {
                    Button("Remove Account", role: .destructive) {}
                    Button("Disconnect \(app.name)", role: .destructive) {}
                }
            }
            .navigationTitle("Manage \(app.name) App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                    }
                    .buttonStyle(.glass)
                    .buttonBorderShape(.circle)
                    .accessibilityLabel("Close")
                }
            }
        }
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    ManageAppView(app: .zomato)
}
