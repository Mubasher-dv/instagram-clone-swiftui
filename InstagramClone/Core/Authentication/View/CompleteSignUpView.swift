import SwiftUI

struct CompleteSignUpView: View {
    @Environment(\.dismiss) var dismiss;
    @EnvironmentObject var viewModel: RegistrationViewModel;

    var body: some View {
        VStack {
            Spacer()
            
            Text("Welcome to Instagram, \(viewModel.username)")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)
                .padding(.horizontal, 24)
                
            
            Text("Click below to complete registration and start using it")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)

                
                Button {
                    Task {
                        try await viewModel.createUser()
                        
                    }
                } label: {
                    Text("Complete Sign Up")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 360, height: 44)
                        .background(Color(.systemBlue))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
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

//#Preview {
//    CompleteSignUpView()
//}
