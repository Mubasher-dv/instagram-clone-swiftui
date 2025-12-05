import SwiftUI

struct ProfileView: View {
    
    let user: User
        
    var posts: [Post] {
        return Post.MOCK_POST.filter({$0.user?.id == user.id})
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            ProfileHeaderView(user: user)
                        
            PostGridView(user: user)
            
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    ProfileView(user: User.MOCK_USER[0])
}
