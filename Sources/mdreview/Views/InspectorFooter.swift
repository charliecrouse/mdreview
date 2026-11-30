import SwiftUI

/// Pinned under the comment list, so the review is read top to bottom and sent from where it ends.
struct InspectorFooter: View {
    let model: ReviewModel

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Label(model.agentWaiting ? "Agent waiting" : "No agent waiting", systemImage: "circle.fill")
                    .foregroundStyle(model.agentWaiting ? AnyShapeStyle(.green) : AnyShapeStyle(.secondary))
                    .accessibilityIdentifier("agentWaiting")
                Spacer()
                Text("\(model.unresolvedCount) open · ⌘↩")
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }
            .font(.caption.weight(.medium))
            Button {
                model.send()
            } label: {
                Label("Send to Agent", systemImage: "paperplane.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.glassProminent)
            .controlSize(.large)
            .disabled(model.unresolvedCount == 0)
            .accessibilityIdentifier("sendToAgent")
            .accessibilityValue("\(model.unresolvedCount) open")
            .help("Copy the review, save it and hand it to a waiting mdreview command (⌘↩)")
        }
        .padding(12)
        .glassEffect(in: .rect(cornerRadius: 0))
    }
}
