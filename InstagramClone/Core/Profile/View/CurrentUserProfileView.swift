import SwiftUI

struct CurrentUserProfileView: View {
    let user: User;
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                // header
                ProfileHeaderView(user: user)
                                
                PostGridView(user: user)
                
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        AuthService.shared.signOut()
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .foregroundStyle(.black)
                    }
                    
                }
            }

        }
    }
}
//#Preview {
//    CurrentUserProfileView()
//}
