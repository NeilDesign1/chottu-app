import SwiftUI

/// Step 1 of Create Circle: search + "Frequently Connected" + an
/// alphabetical directory, multi-select with a chip row for the current
/// selection. "Next" enables once at least one contact is selected.
struct ContactPickerView: View {
    var onBack: () -> Void = {}
    var onNext: (_ selected: [Contact]) -> Void = { _ in }

    @State private var searchText = ""
    @State private var selected: [Contact] = []

    private var isSelectionEmpty: Bool { selected.isEmpty }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back", action: onBack)
                Spacer()
                Text("Create Circle")
                    .font(.system(size: 17, weight: .semibold))
                Spacer()
                Button("Next") { onNext(selected) }
                    .font(.body.weight(.semibold))
                    .disabled(isSelectionEmpty)
                    .fixedSize()
            }
            .padding(.bottom, 16)

            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Name, number, @username", text: $searchText)
                        .font(.system(size: 15))
                }
                .padding(.horizontal, 12)
                .frame(height: 36)
                .background(ChottuColor.fieldBackground, in: RoundedRectangle(cornerRadius: 10, style: .continuous))

                if !selected.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(selected) { contact in
                                selectedChip(contact)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                }

                List {
                    Section("Frequently Connected") {
                        ForEach(filtered(Contact.frequentlyConnected)) { contact in
                            contactRow(contact)
                        }
                    }
                    ForEach(filteredSections(), id: \.letter) { section in
                        Section(section.letter) {
                            ForEach(section.contacts) { contact in
                                contactRow(contact)
                            }
                        }
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .padding(.top, 4)
            }
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .padding(.top, 8)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
    }

    private func filtered(_ contacts: [Contact]) -> [Contact] {
        guard !searchText.isEmpty else { return contacts }
        return contacts.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }

    private func filteredSections() -> [(letter: String, contacts: [Contact])] {
        guard !searchText.isEmpty else { return Contact.directoryBySection }
        return Contact.directoryBySection.compactMap { section in
            let matches = section.contacts.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
            return matches.isEmpty ? nil : (letter: section.letter, contacts: matches)
        }
    }

    private func isSelected(_ contact: Contact) -> Bool {
        selected.contains(contact)
    }

    private func toggle(_ contact: Contact) {
        if let index = selected.firstIndex(of: contact) {
            selected.remove(at: index)
        } else {
            selected.append(contact)
        }
    }

    private func contactRow(_ contact: Contact) -> some View {
        Button {
            toggle(contact)
        } label: {
            HStack(spacing: 12) {
                Circle()
                    .fill(Color(.systemGray4))
                    .frame(width: 32, height: 32)
                    .overlay(Text(String(contact.name.prefix(1))).font(.system(size: 13, weight: .bold)).foregroundStyle(.secondary))
                Text(contact.name)
                    .font(.body)
                    .foregroundStyle(.primary)
                Spacer()
                Image(systemName: isSelected(contact) ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 20))
                    .foregroundStyle(isSelected(contact) ? ChottuColor.accentGreen : Color(.systemGray3))
            }
        }
        .buttonStyle(.plain)
        .listRowBackground(Color.clear)
        .listRowSeparator(.hidden)
    }

    private func selectedChip(_ contact: Contact) -> some View {
        VStack(spacing: 4) {
            ZStack(alignment: .topTrailing) {
                Circle()
                    .fill(Color(.systemGray4))
                    .frame(width: 48, height: 48)
                    .overlay(Text(String(contact.name.prefix(1))).font(.system(size: 17, weight: .bold)).foregroundStyle(.secondary))
                Button { toggle(contact) } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 17))
                        .foregroundStyle(.secondary, Color(.systemGray5))
                }
                .offset(x: 4, y: -4)
            }
            Text(contact.name)
                .font(.caption2)
                .lineLimit(1)
                .frame(width: 52)
        }
    }
}

#Preview {
    NavigationStack {
        ContactPickerView()
    }
}
