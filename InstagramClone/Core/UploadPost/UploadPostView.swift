import SwiftUI
import PhotosUI



struct UploadPostView: View {
    @State var caption: String = "";
    @State private var isPickerPresented: Bool = false;
    @StateObject var uploadPostViewModel = UploadPostViewModel()
    @Binding var tabIndex: Int
    
    
    var body: some View {
        VStack {
            // action tool bar
            HStack {
                Button {
                    caption = "";
                    uploadPostViewModel.selectedImage = nil
                    uploadPostViewModel.postImage = nil;
                    tabIndex = 0;
                } label: {
                    Text("Cancel")
                }
                
                Spacer()
                
                Text("New Post")
                    .fontWeight(.semibold)
                
                Spacer()

                Button {
                    Task {
                        try await uploadPostViewModel.uploadPost(caption: caption)
                        caption = "";
                        uploadPostViewModel.selectedImage = nil;
                        uploadPostViewModel.postImage = nil;
                        tabIndex = 0;
                    }
                    
                } label: {
                    Text("Upload")
                        .fontWeight(.semibold)
                }
            }
            
            
            // post image and caption
            HStack (spacing: 8) {
                if let image =  uploadPostViewModel.postImage {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipped()
                }
                
                
                TextField("Enter Your caption", text: $caption, axis: .vertical)
                    .font(.subheadline)
            }
            
            Spacer()
        }
        .padding(.horizontal)
        .onAppear{
            isPickerPresented.toggle()
        }
        .photosPicker(isPresented: $isPickerPresented, selection: $uploadPostViewModel.selectedImage)
    }
}

#Preview {
    UploadPostView(tabIndex: .constant(2))
}
