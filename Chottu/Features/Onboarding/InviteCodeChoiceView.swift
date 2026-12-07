import SwiftUI

struct InviteCodeChoiceView: View {
    var onBack: () -> Void = {}
    var onHaveCode: () -> Void = {}
    var onJoinWaitlist: () -> Void = {}

    var body: some View {
        OnboardingScaffold(onBack: onBack) {
            VStack(alignment: .leading, spacing: 0) {
                OnboardingHeader(
                    title: "Do you have an invite code?",
                    subtitle: "Chottu is currently invite-only. Enter your code to continue, or join the wait-list."
                )

                Spacer(minLength: 0)

                VStack(spacing: 16) {
                    OnboardingPrimaryButton(title: "Yes, I have a code", action: onHaveCode)
                    OnboardingSecondaryButton(title: "Count me on wait-list", action: onJoinWaitlist)
                }
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    InviteCodeChoiceView()
}
