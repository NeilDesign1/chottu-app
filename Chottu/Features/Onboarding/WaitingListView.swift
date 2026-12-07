import SwiftUI

struct WaitingListView: View {
    var onBack: () -> Void = {}
    var onHaveCodeNow: () -> Void = {}

    var body: some View {
        OnboardingScaffold(onBack: onBack) {
            VStack(spacing: 48) {
                VStack(spacing: 8) {
                    Image("WaitingListIllustration")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 192)

                    VStack(spacing: 8) {
                        Text("You're on the waiting list")
                            .font(.system(.title, design: .default).weight(.bold))
                            .foregroundStyle(ChottuColor.ink)
                        Text("Your place is kept. We'll let you in as soon as we can.\nA friend's code still gets you in right now.")
                            .font(.footnote)
                            .foregroundStyle(ChottuColor.inkSecondary)
                    }
                    .multilineTextAlignment(.center)
                }
                .padding(.vertical, 24)
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemFill))
                .clipShape(RoundedRectangle(cornerRadius: 26))

                OnboardingPrimaryButton(title: "I have a code now", action: onHaveCodeNow)

                Spacer(minLength: 0)
            }
        }
    }
}

#Preview {
    WaitingListView()
}
