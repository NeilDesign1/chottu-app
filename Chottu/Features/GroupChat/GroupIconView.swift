import SwiftUI

/// The colored-circle + emoji "group icon" used in both the Group Chat
/// toolbar and the Group Info header (Figma: BG > Fill + Shadow + Glass
/// Effect, tinted per group, with the emoji centered on top).
struct GroupIconView: View {
    let emoji: String
    let color: Color
    var diameter: CGFloat = 49

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: diameter, height: diameter)
            .overlay(Text(emoji).font(.system(size: diameter * 0.45)))
            .padding(5)
            .glassEffect(.regular, in: Circle())
    }
}

#Preview {
    GroupIconView(emoji: "🏔️", color: Color(red: 0x0d/255, green: 0x96/255, blue: 0x88/255))
}
