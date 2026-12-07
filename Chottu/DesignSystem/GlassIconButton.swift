import SwiftUI

/// A circular Liquid Glass icon button used for toolbar affordances (back, call, …)
/// across multiple Chottu screens — matches the Figma "Button" > BG (Fill + Shadow,
/// Glass Effect) layer group seen on chat/notification/schedule toolbars.
struct GlassIconButton: View {
    let systemImage: String
    var accessibilityLabel: String
    var diameter: CGFloat = 44
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: diameter * 0.36, weight: .medium))
                .foregroundStyle(.primary)
                .frame(width: diameter, height: diameter)
        }
        .buttonStyle(.plain)
        .glassEffect(.regular, in: Circle())
        .accessibilityLabel(accessibilityLabel)
    }
}

#Preview {
    HStack(spacing: 16) {
        GlassIconButton(systemImage: "chevron.left", accessibilityLabel: "Back") {}
        GlassIconButton(systemImage: "phone.fill", accessibilityLabel: "Call") {}
    }
    .padding()
}
