import SwiftUI

struct InviteCodeView: View {
    var onBack: () -> Void = {}
    var onContinue: (String) -> Void = { _ in }

    @State private var code: String = ""
    @FocusState private var fieldFocused: Bool

    var body: some View {
        OnboardingScaffold(onBack: onBack) {
            VStack(alignment: .leading, spacing: 24) {
                OnboardingHeader(
                    title: "Enter your invite code",
                    subtitle: "Ask a friend who already uses Chottu for theirs."
                )

                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(ChottuColor.inkSecondary)
                    TextField("MUMBAI-7K2M9XBQ", text: $code)
                        .font(.system(size: 17))
                        .foregroundStyle(ChottuColor.ink)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .focused($fieldFocused)
                }
                .padding(.horizontal, 14)
                .frame(height: 44)
                .background(ChottuColor.fieldBackground)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                OnboardingPrimaryButton(title: "Continue", isEnabled: !code.isEmpty) {
                    onContinue(code)
                }
            }
        }
        .onAppear { fieldFocused = true }
    }
}

#Preview {
    InviteCodeView()
}
