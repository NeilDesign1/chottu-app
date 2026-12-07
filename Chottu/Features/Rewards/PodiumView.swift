import SwiftUI

/// A flat-top/bottom hexagon ("badge" frame) matching the Figma medal icon.
struct HexagonShape: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        let points: [CGPoint] = [
            CGPoint(x: 0.25 * w, y: 0),
            CGPoint(x: 0.75 * w, y: 0),
            CGPoint(x: w, y: 0.5 * h),
            CGPoint(x: 0.75 * w, y: h),
            CGPoint(x: 0.25 * w, y: h),
            CGPoint(x: 0, y: 0.5 * h),
        ]
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + points[0].x, y: rect.minY + points[0].y))
        for point in points.dropFirst() {
            path.addLine(to: CGPoint(x: rect.minX + point.x, y: rect.minY + point.y))
        }
        path.closeSubpath()
        return path
    }
}

/// One column of the leaderboard podium: a hexagon "medal" badge with the
/// Chottu mascot, sitting on a colored block. The 3rd-place block is shown
/// locked ("?") since that friend hasn't been determined yet.
struct PodiumColumn: View {
    let rank: Int
    let blockHeight: CGFloat
    let badgeDiameter: CGFloat
    let badgeLift: CGFloat
    let frameColor: Color
    let blockColor: Color
    var isLocked: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            badge
                .offset(y: badgeLift)
                .zIndex(1)

            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [blockColor, blockColor.opacity(0.55)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                if isLocked {
                    Text("?")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(.white.opacity(0.9))
                } else {
                    Text("\(rank)")
                        .font(.system(size: 32, weight: .heavy))
                        .foregroundStyle(.white.opacity(0.3))
                }
            }
            .frame(height: blockHeight)
            .offset(y: badgeLift)
        }
    }

    private var badge: some View {
        ZStack {
            Circle()
                .fill(.white)
                .blur(radius: 12)
                .frame(width: badgeDiameter + 10, height: badgeDiameter + 10)

            Image("ChottuAvatar")
                .resizable()
                .scaledToFill()
                .frame(width: badgeDiameter, height: badgeDiameter)
                .clipShape(HexagonShape())
                .overlay(HexagonShape().stroke(frameColor, lineWidth: 3))
                .opacity(isLocked ? 0.35 : 1)
                .blur(radius: isLocked ? 2 : 0)
        }
    }
}

/// Figma node 810:14175 podium: silver (2nd) left, gold (1st) center and
/// tallest, bronze (3rd) right, shown locked/unrevealed.
struct LeaderboardPodium: View {
    var body: some View {
        HStack(alignment: .bottom, spacing: 14) {
            PodiumColumn(
                rank: 2,
                blockHeight: 82,
                badgeDiameter: 60,
                badgeLift: 20,
                frameColor: Color(red: 0xE2 / 255, green: 0x87 / 255, blue: 0x3D / 255),
                blockColor: Color(red: 0x43 / 255, green: 0x57 / 255, blue: 0x72 / 255)
            )
            PodiumColumn(
                rank: 1,
                blockHeight: 104,
                badgeDiameter: 72,
                badgeLift: 26,
                frameColor: Color(red: 0xFF / 255, green: 0x9D / 255, blue: 0x00 / 255),
                blockColor: Color(red: 0xF6 / 255, green: 0x83 / 255, blue: 0x26 / 255)
            )
            PodiumColumn(
                rank: 3,
                blockHeight: 70,
                badgeDiameter: 60,
                badgeLift: 20,
                frameColor: Color(red: 0xE2 / 255, green: 0x87 / 255, blue: 0x3D / 255),
                blockColor: Color(red: 0xEC / 255, green: 0x9A / 255, blue: 0x16 / 255),
                isLocked: true
            )
        }
        .padding(.top, 36)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    LeaderboardPodium()
        .padding()
}
