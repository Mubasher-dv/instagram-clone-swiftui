//
//  FeedCell.swift
//  InstagramClone
//
//  Created by CP on 05/11/2025.
//

import SwiftUI
import Kingfisher

struct FeedCell: View {
    let post: Post;
    
    var body: some View {
        VStack {
            // profile user
            HStack {
                CircularProfileImageView(user: post.user, size: .xsmall)
                
                if let username = post.user?.username {
                    Text(username)
                        .font(.footnote)
                        .fontWeight(.semibold)
                }
                
                
                Spacer()
            }
            .padding(.leading, 8)
            
            // post image
            KFImage(URL(string: post.imageUrl))
                .resizable()
                .scaledToFill()
                .frame(height: 400)
                .clipShape(Rectangle())
            
            
            HStack (spacing: 16) {
                Button {
                    print("like post")
                } label: {
                    Image(systemName: "heart")
                        .imageScale(.large)
                }
                
                Button {
                    print("Comment on post")
                } label: {
                    Image(systemName: "bubble.right")
                        .imageScale(.large)
                        
                }
                
                Button {
                    print("share post")
                } label: {
                    Image(systemName: "paperplane")
                        .imageScale(.large)
                }
                
                Spacer()

            }
            .padding(.leading)
            .padding(.top, 4)
            .foregroundStyle(.black)
            
            // likes label
            Text("\(post.likes) Likes")
                .font(.footnote)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 10)
                .padding(.top,2)
            
            // caption label
            HStack{
                if let username = post.user?.username {
                    Text("\(username) ")
                        .fontWeight(.semibold)
                    + Text(post.caption)
                }
                
                
                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .font(.footnote)
            .padding(.leading, 10)
            
            
            Text("\(post.timeStamp)")
                .font(.footnote)
                .foregroundStyle(.gray)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 10)
                .padding(.top, 0.5)


        }
    }
}

#Preview {
    FeedCell(post: Post.MOCK_POST[0])
}
