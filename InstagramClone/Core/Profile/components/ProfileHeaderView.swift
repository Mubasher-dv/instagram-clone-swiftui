import SwiftUI

struct ProfileHeaderView: View {
    let user: User;
    @State private var showEditProfile = false;
    
    var body: some View {
        VStack (alignment: .leading, spacing: 8) {
            HStack {
                CircularProfileImageView(user: user, size: .large)
                
                Spacer()
                
                HStack(spacing: 8){
                    StatView(value: 3, title: "Posts")
                    StatView(value: 12, title: "Followers")
                    StatView(value: 1, title: "Following")
                }
            }
            
            // name and bio
            VStack(alignment: .leading, spacing: 4) {
                if let fullName = user.fullName {
                    Text(fullName)
                        .font(.footnote)
                        .fontWeight(.semibold)
                }
                
                if let bio = user.bio {
                    Text(bio)
                        .font(.footnote)
                }
                
                Text("\(user.username)")
            }
            
            // action button
            Button {
                if user.isCurrentUser {
                    showEditProfile.toggle()
                }
            } label: {
                Text(user.isCurrentUser ? "Edit Profile": "Follow")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(width: 360, height: 32)
                    .foregroundStyle(user.isCurrentUser ? .black: .white)
                    .background(user.isCurrentUser ? .white : Color(.systemBlue))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .overlay (
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(user.isCurrentUser  ? .gray : .clear ,lineWidth: 1)
                    )
            }
            
            
        }
        .padding()
        .fullScreenCover(isPresented: $showEditProfile) {
            EditProfileView(user: user)
        }
        
        Divider()
    }
}

#Preview {
    ProfileHeaderView(user: User.MOCK_USER[1])
}
