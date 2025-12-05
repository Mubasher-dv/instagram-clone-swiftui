//
//  PostGridViewModel.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import Foundation

class PostGridViewModel: ObservableObject{
    @Published var posts: [Post] = []
    private let user: User;
    
    init( user: User) {
        self.user = user
    }
    
    @MainActor
    func fetchUserPosts()async throws{
        self.posts = try await PostService.fetchUserPosts(uid: user.id)
        
        for i in 0 ..< posts.count {
            posts[i].user = user;
        }
    }
}
