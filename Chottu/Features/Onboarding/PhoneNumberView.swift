import SwiftUI

struct PhoneNumberView: View {
    @State private var phoneNumber: String = ""
    @State private var agreedToTerms: Bool = true
    @FocusState private var fieldFocused: Bool

    var onContinue: (String) -> Void = { _ in }

    private var canContinue: Bool {
        agreedToTerms && phoneNumber.count >= 10
    }

    var body: some View {
        OnboardingScaffold(showBackButton: false) {
            VStack(alignment: .leading, spacing: 24) {
                OnboardingHeader(
                    title: "Enter your mobile number",
                    subtitle: "We'll send you a one-time code to verify it's you.",
                    subtitleFont: .system(size: 15)
                )

                VStack(alignment: .leading, spacing: 10) {
                    phoneField
                    termsRow
                }

                Spacer(minLength: 0)

                OnboardingPrimaryButton(title: "Continue", isEnabled: canContinue) {
                    onContinue(phoneNumber)
                }
            }
        }
        .onTapGesture { fieldFocused = false }
    }

    private var phoneField: some View {
        HStack(spacing: 0) {
            Text("🇮🇳+91")
                .font(.system(size: 17))
                .foregroundStyle(ChottuColor.ink)
                .padding(.leading, 16)

            Rectangle()
                .fill(ChottuColor.divider)
                .frame(width: 1, height: 24)
                .padding(.horizontal, 12)

            TextField("98765 43210", text: $phoneNumber)
                .font(.system(size: 17))
                .foregroundStyle(ChottuColor.ink)
                .keyboardType(.numberPad)
                .focused($fieldFocused)
        }
        .frame(height: 54)
        .padding(.trailing, 16)
        .background(ChottuColor.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var termsRow: some View {
        HStack(alignment: .top, spacing: 12) {
            Button {
                agreedToTerms.toggle()
            } label: {
                RoundedRectangle(cornerRadius: 5)
                    .fill(ChottuColor.ink)
                    .frame(width: 20, height: 20)
                    .overlay {
                        if agreedToTerms {
                            Image(systemName: "checkmark")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.white)
                        }
                    }
            }
            .buttonStyle(.plain)

            Text("I'm 18 or older and I agree to the Terms and Privacy Policy.")
                .font(.system(size: 13))
                .foregroundStyle(ChottuColor.inkSecondary)
        }
    }
}

#Preview {
    PhoneNumberView()
}
