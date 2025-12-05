//
//  PaginationExampleView.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import SwiftUI

struct PaginationExampleView: View {
    @StateObject private var viewModel = PaginationExampleViewModel();
    
    @State private var showAlert = false;
    
    var body: some View {
        NavigationStack{
            List {
                ForEach(viewModel.coins) { coin in
                    CoinRowView(coin: coin)
                }
            }
            .onReceive(viewModel.$error, perform: {
                error in
                if error != nil {
                    showAlert.toggle()
                }
            })
            .alert("Error", isPresented: $showAlert) {
                Button {
                    showAlert.toggle();
                } label: {
                    Text("Cancel")
                }
                
            } message: {
                Text(viewModel.error?.localizedDescription ?? "")

            }
            .navigationTitle("Pagination Example")
            .navigationBarTitleDisplayMode(.inline)
            
        }
    }
}

#Preview {
    PaginationExampleView()
}
