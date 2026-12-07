import SwiftUI

struct AppRootView: View {
    @State private var isOnboarded = false
    @State private var showSplash = true

    var body: some View {
        Group {
            if showSplash {
                SplashView()
            } else if isOnboarded {
                RootTabView()
            } else {
                OnboardingFlowView(onFinished: { isOnboarded = true })
            }
        }
        .task {
            try? await Task.sleep(for: .seconds(1.1))
            withAnimation(.easeInOut(duration: 0.25)) { showSplash = false }
        }
    }
}

#Preview {
    AppRootView()
}
