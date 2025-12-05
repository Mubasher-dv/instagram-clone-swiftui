import SwiftUI

struct CreateUsernameView: View {
    @Environment(\.dismiss) var dismiss;
    @EnvironmentObject var viewModel: RegistrationViewModel;

    var body: some View {
        VStack {
            Text("Add Your Username")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)
            
            Text("Pick a user name for your new account, you can always change it later")
                .font(.footnote)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
            
            VStack {
                TextField("Enter Your username", text: $viewModel.username)
                    .textInputAutocapitalization(.none)
                    .modifier(IGTextFieldModifier())
                
                NavigationLink {
                    CreatePasswordView()
                        .navigationBarBackButtonHidden()
                    
                } label: {
                    Text("Next")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 360, height: 44)
                        .background(Color(.systemBlue))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }.padding(.vertical)
                
            }.padding(.vertical)
            
            Spacer()
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Image(systemName: "chevron.left")
                    .imageScale(.large)
                    .onTapGesture {
                        dismiss()
                    }
            }
            
        }

    }
}

#Preview {
    CreateUsernameView()
}
