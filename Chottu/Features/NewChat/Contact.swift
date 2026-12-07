import SwiftUI

/// A pickable contact in the Create Circle flow (Figma's contact-picker
/// screens — "Frequently Connected" + an alphabetical directory).
struct Contact: Identifiable, Hashable {
    let id = UUID()
    let name: String
}

extension Contact {
    static let frequentlyConnected: [Contact] = [
        Contact(name: "Steve"), Contact(name: "Ket"), Contact(name: "Leo"),
    ]

    static let directory: [Contact] = [
        Contact(name: "Aaron"), Contact(name: "Adam"), Contact(name: "Aiden"),
        Contact(name: "Ava"), Contact(name: "Alice"),
        Contact(name: "Benjamin"), Contact(name: "Bennett"),
        Contact(name: "Priya"), Contact(name: "Rohan"), Contact(name: "Jordan"), Contact(name: "Noah"),
    ]

    /// Directory grouped by first-letter section, sorted A→Z (matches the
    /// Figma picker's "A", "B", … section headers).
    static var directoryBySection: [(letter: String, contacts: [Contact])] {
        Dictionary(grouping: directory) { String($0.name.prefix(1)).uppercased() }
            .map { (letter: $0.key, contacts: $0.value.sorted { $0.name < $1.name }) }
            .sorted { $0.letter < $1.letter }
    }
}
