import SwiftUI

/// Chottu accent + status colors lifted from the Figma "Chottu" design system.
/// Semantic grays/labels/backgrounds intentionally use native system colors
/// (Color(.systemBackground), .primary, etc.) instead of hardcoded hex so the
/// app tracks light/dark mode and Dynamic Type automatically.
enum ChottuColor {
    static let accentBlue = Color(red: 0x00/255, green: 0x88/255, blue: 0xFF/255)
    static let accentGreen = Color(red: 0x34/255, green: 0xC7/255, blue: 0x59/255)
    static let accentOrange = Color(red: 0xFF/255, green: 0x8D/255, blue: 0x28/255)
    static let accentRed = Color(red: 0xFF/255, green: 0x38/255, blue: 0x3C/255)

    // Onboarding flow uses a slightly warmer "ink" palette rather than pure
    // system black/gray — lifted directly from the Figma literal hex values.
    static let ink = Color(red: 0x12/255, green: 0x15/255, blue: 0x1C/255)
    static let inkSecondary = Color(red: 0x66/255, green: 0x6B/255, blue: 0x75/255)
    static let fieldBackground = Color(red: 0xF2/255, green: 0xF2/255, blue: 0xF7/255)
    static let link = Color(red: 0x00/255, green: 0x6B/255, blue: 0xF2/255)
    static let divider = Color(red: 0xD6/255, green: 0xD9/255, blue: 0xDE/255)
}

enum ChottuMetrics {
    static let margin: CGFloat = 16
    static let sheetTopRadius: CGFloat = 38
    static let sheetBottomRadius: CGFloat = 58
    static let grabberWidth: CGFloat = 60
    static let grabberHeight: CGFloat = 4
}
