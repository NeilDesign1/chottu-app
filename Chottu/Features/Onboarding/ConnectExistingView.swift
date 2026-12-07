import SwiftUI

struct ConnectExistingView: View {
    var onBack: () -> Void = {}
    var onImport: () -> Void = {}
    var onStartFresh: () -> Void = {}

    var body: some View {
        OnboardingScaffold(onBack: onBack) {
            VStack(alignment: .leading, spacing: 0) {
                OnboardingHeader(
                    title: "Do you want to connect your existing Chottu?",
                    subtitle: "Connect your existing Chottu here, or start fresh with a new one."
                )

                Spacer(minLength: 0)

                VStack(spacing: 16) {
                    OnboardingPrimaryButton(title: "Import chottu", action: onImport)
                    OnboardingSecondaryButton(title: "Start Freshly", action: onStartFresh)
                }
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    ConnectExistingView()
}
