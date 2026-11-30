import MDReviewCore
import SwiftUI

struct CommentsInspector: View {
    let model: ReviewModel
    @FocusState private var focusedField: ReviewComment.ID?

    var body: some View {
        VStack(spacing: 0) {
            if model.visibleComments.isEmpty {
                ContentUnavailableView(
                    model.comments.isEmpty ? "No comments" : "No \(model.filter.rawValue.lowercased()) comments",
                    systemImage: "text.bubble",
                    description: Text(
                        model.comments.isEmpty
                            ? "Select text and press ⌥⌘M, or press ⇧⌥⌘M to comment on the whole file."
                            : "Choose another filter above."))
            } else {
                ScrollView {
                    LazyVStack(spacing: 10) {
                        ForEach(Array(model.comments.enumerated()), id: \.element.id) { index, comment in
                            if model.filter.includes(comment) {
                                CommentCard(
                                    number: index + 1,
                                    comment: comment,
                                    text: text(of: comment.id),
                                    isFocused: model.focusedComment == comment.id,
                                    focusedField: $focusedField,
                                    onSelect: { model.reveal(comment) },
                                    onDelete: { model.delete(comment.id) },
                                    onResolve: { model.setResolved($0, for: comment.id) }
                                )
                            }
                        }
                    }
                    .padding(12)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)  // glass fills the column even when empty
        .safeAreaInset(edge: .top, spacing: 0) { InspectorHeader(model: model) }
        .safeAreaInset(edge: .bottom, spacing: 0) { InspectorFooter(model: model) }
        .background(BehindWindowGlass().ignoresSafeArea())
        .onChange(of: model.focusedComment) { _, id in focusedField = id }
    }

    /// Bound by id, not position: a field still editing a comment that was just deleted, or that left with the
    /// file, reads and writes nothing instead of indexing past the end of the list.
    private func text(of id: ReviewComment.ID) -> Binding<String> {
        Binding(
            get: { model.text(of: id) },
            set: { model.setText($0, for: id) })
    }
}
