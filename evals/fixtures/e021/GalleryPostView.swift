import SwiftUI

struct GalleryPostView: View {
    let post: Post
    @EnvironmentObject var api: GalleryAPI

    var body: some View {
        ScrollView {
            AsyncImage(url: post.imageURL)
            Text(post.authorName)
            Menu("More") {
                Button("Report drawing") { Task { await api.report(postId: post.id) } }
            }
            // Anyone signed in can comment on any drawing.
            ForEach(post.comments) { comment in
                VStack(alignment: .leading) {
                    Text(comment.authorName).bold()
                    Text(comment.text)
                }
            }
            CommentField(postId: post.id)
        }
    }
}
