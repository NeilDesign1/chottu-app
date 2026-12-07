import Combine
import SwiftUI

struct OTPVerificationView: View {
    let phoneNumber: String
    var onBack: () -> Void = {}
    var onEditNumber: () -> Void = {}
    var onVerified: (String) -> Void = { _ in }

    private let digitCount = 6
    @State private var code: String = ""
    @State private var secondsRemaining = 28
    @FocusState private var fieldFocused: Bool

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        OnboardingScaffold(onBack: onBack) {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Enter the code")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(ChottuColor.ink)

                    HStack {
                        VStack(alignment: .leading, spacing: 0) {
                            Text("We sent a code to")
                            Text(phoneNumber)
                        }
                        .font(.system(size: 14))
                        .foregroundStyle(ChottuColor.inkSecondary)

                        Spacer()

                        Button("Edit", action: onEditNumber)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(ChottuColor.link)
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    otpBoxes

                    Text(secondsRemaining > 0 ? "Didn't get a code? Resend in 0:\(String(format: "%02d", secondsRemaining))" : "Didn't get a code? Resend now")
                        .font(.system(size: 12.5))
                        .foregroundStyle(ChottuColor.inkSecondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                }

                Spacer(minLength: 0)
            }
        }
        .background(
            TextField("", text: $code)
                .keyboardType(.numberPad)
                .focused($fieldFocused)
                .opacity(0)
                .allowsHitTesting(false)
        )
        .onTapGesture { fieldFocused = true }
        .onAppear { fieldFocused = true }
        .onChange(of: code) { _, newValue in
            let digits = String(newValue.filter(\.isNumber).prefix(digitCount))
            if digits != newValue { code = digits }
            if digits.count == digitCount { onVerified(digits) }
        }
        .onReceive(timer) { _ in
            if secondsRemaining > 0 { secondsRemaining -= 1 }
        }
    }

    private var otpBoxes: some View {
        HStack(spacing: 10) {
            ForEach(0..<digitCount, id: \.self) { index in
                let digit = Array(code).count > index ? String(Array(code)[index]) : nil
                let isActive = Array(code).count == index

                RoundedRectangle(cornerRadius: 12)
                    .fill(ChottuColor.fieldBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(isActive ? ChottuColor.ink : .clear, lineWidth: 1.5)
                    )
                    .overlay {
                        if let digit {
                            Text(index < Array(code).count - 1 || code.count == digitCount ? "●" : digit)
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(ChottuColor.ink)
                        }
                    }
                    .frame(width: 46, height: 56)
            }
        }
    }
}

#Preview {
    OTPVerificationView(phoneNumber: "+91 98765 43210")
}
