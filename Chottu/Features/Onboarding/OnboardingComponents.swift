import SwiftUI

/// Shared "Button - Liquid Glass - Text" components from the Figma design system.
/// Maps directly to the native iOS 26+ Liquid Glass button styles.
struct OnboardingPrimaryButton: View {
    let title: String
    var isEnabled: Bool = true
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body.weight(.semibold))
                .frame(maxWidth: .infinity)
        }
        .controlSize(.large)
        .buttonStyle(.glassProminent)
        .buttonBorderShape(.capsule)
        .tint(ChottuColor.accentBlue)
        .disabled(!isEnabled)
    }
}

struct OnboardingSecondaryButton: View {
    let title: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body.weight(.semibold))
                .frame(maxWidth: .infinity)
        }
        .controlSize(.large)
        .buttonStyle(.glass)
        .buttonBorderShape(.capsule)
    }
}

/// "Buttons44pt" (Back) component — a circular glass back button.
struct OnboardingBackButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "chevron.left")
                .font(.body.weight(.semibold))
                .frame(width: 44, height: 44)
        }
        .buttonStyle(.glass)
        .buttonBorderShape(.circle)
        .accessibilityLabel("Back")
    }
}

/// Shared headline block used across onboarding screens (custom 32pt bold
/// title + secondary body copy — a deliberate deviation from the standard
/// Dynamic Type scale used consistently across this whole flow in Figma).
struct OnboardingHeader: View {
    let title: String
    let subtitle: String
    var subtitleFont: Font = .system(size: 14)

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(ChottuColor.ink)
                .fixedSize(horizontal: false, vertical: true)
            Text(subtitle)
                .font(subtitleFont)
                .foregroundStyle(ChottuColor.inkSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// Common scaffold: back button toolbar + safe content padding matching the
/// Figma "Screen" / "Content Area" margins (16pt side margins, content
/// starting below the status bar).
struct OnboardingScaffold<Content: View>: View {
    var showBackButton: Bool = true
    var onBack: () -> Void = {}
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if showBackButton {
                OnboardingBackButton(action: onBack)
                    .padding(.leading, 12)
                    .padding(.top, 8)
            }
            content
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.top, showBackButton ? 24 : 56)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(.systemBackground))
        .toolbar(.hidden, for: .navigationBar)
    }
}
