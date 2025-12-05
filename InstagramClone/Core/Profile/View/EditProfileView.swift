import SwiftUI
import PhotosUI;

struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss;
    
    @StateObject var viewModel: EditProfileViewModel
    
    init(user:User){
        self._viewModel = StateObject(wrappedValue: EditProfileViewModel(user: user))
    }
    
    var body: some View {
        VStack {
            VStack {
                HStack {
                    Button("Cancel"){
                        dismiss()
                    }
                    
                    Spacer()
                    
                    Text("Edit Profile")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    Button("Done"){
                        Task {
                            try await viewModel.updateUserData()
                            
                            dismiss()
                        }
                    }
                    
                }
                .padding(.horizontal)
                
                Divider()
            }
            
            PhotosPicker(selection: $viewModel.selectedImage){
                VStack {
                    if let image = viewModel.profileImage {
                        image
                            .resizable()
                            .frame(width: 80, height: 80)
                            .foregroundStyle(.white)
                            .background(.gray)
                            .clipShape(Circle())
                    }else {
                        CircularProfileImageView(user: viewModel.user, size: .large)
                    }
                    
                    
                    Text("Edit Profile Picture")
                        .font(.footnote)
                        .fontWeight(.semibold)
                    
                    Divider()
                }
                
            }
            .padding(.vertical)
            
            VStack {
                EditProfileRowView(title: "Name", placeHolder: "Enter Your name", text: $viewModel.fullName)
                
                EditProfileRowView(title: "Bio", placeHolder: "Enter Bio", text: $viewModel.bio)
            }
            
            Spacer()
        }
    }
}

#Preview {
    EditProfileView(user: User.MOCK_USER[0])
}


struct EditProfileRowView:View {
    let title: String;
    let placeHolder:String;
    @Binding var text: String
    
    var body: some View {
        HStack {
            Text(title)
                .padding(.leading, 8)
                .frame(width: 100, alignment: .leading)
            
            VStack {
                TextField(placeHolder, text: $text)
                
                Divider()
            }
            .font(.subheadline)
            .frame(height: 36)
        }
    }
}
