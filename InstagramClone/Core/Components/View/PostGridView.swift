import SwiftUI

struct PostGridView: View {
    @StateObject var postGridViewModel: PostGridViewModel;
        
    init(user: User) {
        self._postGridViewModel = StateObject(wrappedValue: PostGridViewModel(user: user))
    }
    
    private let imageDimention = (UIScreen.main.bounds.width / 3) - 1
    
    private let gridItems: [GridItem] = [
        .init(.flexible(),spacing: 1),
        .init(.flexible(),spacing: 1),
        .init(.flexible(),spacing: 1)
    ];
    
    var body: some View {
        LazyVGrid(columns: gridItems, spacing: 2){
            ForEach(postGridViewModel.posts){post in
                Image(post.imageUrl)
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageDimention, height: imageDimention)
                    .clipped()
            }
        }
    }
}

#Preview {
    PostGridView( user: User.MOCK_USER[2])
}
