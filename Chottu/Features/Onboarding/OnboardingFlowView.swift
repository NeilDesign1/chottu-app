import SwiftUI

/// Drives the onboarding sequence in the order laid out in Figma:
/// Phone -> OTP -> Connect existing chottu -> Invite code choice ->
/// (Invite code entry | Waiting list -> Invite code entry) -> done.
struct OnboardingFlowView: View {
    var onFinished: () -> Void = {}

    private enum Step: Hashable {
        case otp(phoneNumber: String)
        case connectExisting
        case inviteCodeChoice
        case inviteCode
        case waitingList
    }

    @State private var path: [Step] = []

    var body: some View {
        NavigationStack(path: $path) {
            PhoneNumberView(onContinue: { phoneNumber in
                path.append(.otp(phoneNumber: phoneNumber))
            })
            .navigationDestination(for: Step.self) { step in
                switch step {
                case .otp(let phoneNumber):
                    OTPVerificationView(
                        phoneNumber: phoneNumber,
                        onBack: { path.removeLast() },
                        onEditNumber: { path.removeLast() },
                        onVerified: { _ in path.append(.connectExisting) }
                    )

                case .connectExisting:
                    ConnectExistingView(
                        onBack: { path.removeLast() },
                        onImport: { onFinished() },
                        onStartFresh: { path.append(.inviteCodeChoice) }
                    )

                case .inviteCodeChoice:
                    InviteCodeChoiceView(
                        onBack: { path.removeLast() },
                        onHaveCode: { path.append(.inviteCode) },
                        onJoinWaitlist: { path.append(.waitingList) }
                    )

                case .inviteCode:
                    InviteCodeView(
                        onBack: { path.removeLast() },
                        onContinue: { _ in onFinished() }
                    )

                case .waitingList:
                    WaitingListView(
                        onBack: { path.removeLast() },
                        onHaveCodeNow: { path.append(.inviteCode) }
                    )
                }
            }
        }
    }
}

#Preview {
    OnboardingFlowView()
}
