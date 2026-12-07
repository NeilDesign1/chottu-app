import SwiftUI

/// The Apple "Segmented Control" iOS 27 UI kit component (as actually used
/// throughout this app's Figma screens): a capsule track with a floating
/// white pill behind the selected segment. `.large` is 50pt tall and used
/// for primary top-of-screen controls (Activity hub, Rewards, Apps);
/// `.small` is a shorter secondary variant (e.g. Rewards' time-range filter).
struct ChottuSegmentedControl<Option: Identifiable & Hashable>: View {
    @Binding var selection: Option
    let options: [Option]
    let label: (Option) -> String
    var size: Size = .large
    /// Optional small count badge shown next to one segment's label (e.g.
    /// the Activity hub's unread-notifications count).
    var badge: ((Option) -> Int?)? = nil

    enum Size {
        case large, small

        var height: CGFloat {
            switch self {
            case .large: 50
            case .small: 38
            }
        }

        var verticalPadding: CGFloat {
            switch self {
            case .large: 12
            case .small: 8
            }
        }
    }

    var body: some View {
        HStack(spacing: 2) {
            ForEach(options) { option in
                Button {
                    withAnimation(.snappy(duration: 0.2)) { selection = option }
                } label: {
                    HStack(spacing: 4) {
                        Text(label(option))
                        if let count = badge?(option), count > 0 {
                            Text("\(count)")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(.white)
                                .frame(minWidth: 16, minHeight: 16)
                                .background(Color.black, in: Circle())
                        }
                    }
                    .font(size == .large ? .subheadline.weight(selection == option ? .semibold : .regular) : .footnote.weight(selection == option ? .semibold : .regular))
                    .foregroundStyle(selection == option ? Color.primary : Color.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, size.verticalPadding)
                    .background {
                        if selection == option {
                            Capsule().fill(Color(.systemBackground))
                                .shadow(color: .black.opacity(0.12), radius: 2, y: 1)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .frame(height: size.height)
        .background(Color(.tertiarySystemFill), in: Capsule())
    }
}

#Preview {
    @Previewable @State var selection = AppsSegment.apps
    ChottuSegmentedControl(selection: $selection, options: AppsSegment.allCases, label: \.rawValue)
        .padding()
}
