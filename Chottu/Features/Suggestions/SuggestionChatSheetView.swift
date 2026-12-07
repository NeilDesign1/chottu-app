import SwiftUI

/// Figma "Suggestions clicked" sheet (medium detent) — a quick chat with
/// Chottu seeded with the tapped suggestion's content.
struct SuggestionChatSheetView: View {
    let suggestion: Suggestion
    var onDismiss: () -> Void = {}

    @State private var draft: String = ""

    private var seedMessage: String {
        "\(suggestion.title)! Want to chat about this?"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView {
                    VStack(spacing: 16) {
                        VStack(spacing: 6) {
                            Image("ChottuMascot")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 56, height: 56)
                                .clipShape(Circle())
                            Text("Chottu")
                                .font(.subheadline.weight(.semibold))
                        }
                        .padding(.top, 8)

                        HStack {
                            Text(seedMessage)
                                .font(.body)
                                .padding(14)
                                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 20))
                            Spacer(minLength: 40)
                        }

                        HStack {
                            Spacer(minLength: 40)
                            Text("Yeah, tell me more about this")
                                .font(.body)
                                .padding(14)
                                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 20))
                        }
                    }
                    .padding(.horizontal, ChottuMetrics.margin)
                }

                HStack(spacing: 10) {
                    TextField("Message", text: $draft)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .glassEffect(.regular, in: Capsule())
                    Button {
                        draft = ""
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 15, weight: .semibold))
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.glassProminent)
                    .buttonBorderShape(.circle)
                    .tint(ChottuColor.accentBlue)
                }
                .padding(.horizontal, ChottuMetrics.margin)
                .padding(.vertical, 10)
            }
            .navigationTitle("Ask Chottu to work on this Suggestions")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        onDismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                    .buttonStyle(.glass)
                    .buttonBorderShape(.circle)
                    .accessibilityLabel("Close")
                }
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    Text("Host").sheet(isPresented: .constant(true)) {
        SuggestionChatSheetView(suggestion: Suggestion.sample[0])
    }
}
