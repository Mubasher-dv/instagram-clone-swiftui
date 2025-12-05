//
//  PostService.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import Foundation
import FirebaseFirestore

struct PostService {
    
    private static let postCollections = Firestore.firestore().collection("posts")
    
    static func fetchPosts()async throws -> [Post] {
        let snapshot = try await postCollections.getDocuments();
//        self.posts = try snapshot.documents.compactMap({document in
//            let post = try document.data(as: Post.self)
//            return post
//        })
        
        var posts = try snapshot.documents.compactMap({try $0.data(as: Post.self)})
        
        for i in 0 ..< posts.count {
            let post = posts[i]
            let ownerUid = post.ownerUid;
            let postUser = try await UserService.fetchUser(uid: ownerUid);
            posts[i].user = postUser
        }
        
        return posts;
    }
    
    static func fetchUserPosts(uid: String) async throws -> [Post] {
        let snapshot = try await postCollections.whereField("ownerUid", isEqualTo: uid).getDocuments()
        
        return try snapshot.documents.compactMap({try $0.data(as: Post.self)})
    
    }
}
