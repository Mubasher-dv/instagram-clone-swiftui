//
//  AddEmailView.swift
//  InstagramClone
//
//  Created by CP on 06/11/2025.
//

import SwiftUI

struct AddEmailView: View {
    @Environment(\.dismiss) var dismiss;
    @EnvironmentObject var viewModel: RegistrationViewModel;
    
    
    
    var body: some View {
        VStack {
            Text("Add Your Email")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)
            
            Text("You'll use this email to sign into your account")
                .font(.footnote)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
            
            VStack {
                TextField("Enter Your Email", text: $viewModel.email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)        // disables autocorrect suggestions
                    .keyboardType(.emailAddress)         // ensures email-style input (no caps)
                    .modifier(IGTextFieldModifier())
                
                NavigationLink {
                    CreateUsernameView()
                        .navigationBarBackButtonHidden(true)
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

//#Preview {
//    AddEmailView()
//}
