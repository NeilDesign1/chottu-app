import SwiftUI

struct InstalledApp: Identifiable, Hashable {
    let id: String
    let name: String
    let statusText: String
    let cardBackground: String
    let logoAsset: String
    let logoHasOwnBackground: Bool

    static let zomato = InstalledApp(
        id: "zomato",
        name: "Zomato",
        statusText: "App is Installed.",
        cardBackground: "ZomatoCardBackground",
        logoAsset: "ZomatoLogo",
        logoHasOwnBackground: true
    )

    static let uber = InstalledApp(
        id: "uber",
        name: "Uber",
        statusText: "App is Installed.",
        cardBackground: "UberCardBackground",
        logoAsset: "UberLogo",
        logoHasOwnBackground: true
    )
}

struct RecommendedApp: Identifiable {
    let id: String
    let name: String
    let subtitle: String
    let logoAsset: String?
    let systemImage: String?
    let tintBackground: Color?

    static let samples: [RecommendedApp] = [
        RecommendedApp(id: "swiggy", name: "Swiggy", subtitle: "Food delivery App", logoAsset: "SwiggyLogo", systemImage: nil, tintBackground: Color(red: 0xFC/255, green: 0x80/255, blue: 0x19/255)),
        RecommendedApp(id: "gmail", name: "Gmail", subtitle: "Email app", logoAsset: "GmailLogo", systemImage: nil, tintBackground: Color(.systemGray5)),
        RecommendedApp(id: "blinkit", name: "Blinkit", subtitle: "Delivery App", logoAsset: nil, systemImage: nil, tintBackground: nil),
    ]
}

enum AppsSegment: String, CaseIterable, Identifiable {
    case apps = "Apps"
    case mcps = "MCPs"
    case skills = "Skills"
    case miniApps = "Mini-apps"

    var id: String { rawValue }
}
