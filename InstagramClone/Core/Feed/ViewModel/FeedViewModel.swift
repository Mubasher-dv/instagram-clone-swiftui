
import Foundation
import FirebaseFirestore;


class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = [];
    
    func fetchPosts() async throws {
        self.posts = try await PostService.fetchPosts()
    }
}
