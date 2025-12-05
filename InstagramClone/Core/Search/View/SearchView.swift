//
//  SearchView.swift
//  InstagramClone
//
//  Created by CP on 05/11/2025.
//

import SwiftUI

struct SearchView: View {
    @State var search: String = "";
    @StateObject var searchViewModel = SearchViewModel();
    
    
    var body: some View {
        NavigationStack{
            ScrollView {
                LazyVStack (spacing: 16) {
                    ForEach(searchViewModel.users){user in
                        NavigationLink(value: user) {
                            HStack {
                                CircularProfileImageView(user: user, size: .xsmall)
                                
                                VStack (alignment: .leading) {
                                    Text(user.username)
                                        .fontWeight(.semibold)
                                    
                                    if let fullName = user.fullName {
                                        Text(fullName)
                                    }
                                }
                                .font(.footnote)
                                
                                
                                Spacer()
                            }.padding(.horizontal)
                        }
                    }
                }
                .foregroundStyle(.black)
                .padding(.top)
                .searchable(text: $search)
            }
            .navigationDestination(for: User.self, destination: { user in
                ProfileView(user: user)
            })
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

//#Preview {
//    SearchView()
//}
