import SwiftUI

/// Figma node 683:5690 — shown briefly on cold launch before the app knows
/// whether the user is onboarded.
struct SplashView: View {
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(red: 0x2d/255, green: 0xbb/255, blue: 0xff/255))
                .overlay {
                    Image("ChottuMascotSplash")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                }
                .aspectRatio(370.0 / 600.0, contentMode: .fit)
        }
        .padding(.horizontal, ChottuMetrics.margin)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    SplashView()
}
