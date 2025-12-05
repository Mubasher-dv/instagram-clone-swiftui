//
//  CoinRowView.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import SwiftUI

struct CoinRowView: View {
    let coin: Coin;
    
    var body: some View {
        HStack {
            Text("\(coin.marketCapRank)")
                .foregroundStyle(.gray)
                .font(.caption)
            
            AsyncImage(url: coin.imageUrl){
                image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                
            } placeholder: {
                Circle()
                    .frame(width: 32, height: 32)
                    .background(Color(.systemGray5))
            }
            
            VStack {
                Text(coin.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(.leading, 4)
                
                Text(coin.symbol.uppercased())
                    .font(.caption)
                    .padding(.leading, 6)
            }
            .padding(.leading, 2)
            
            Spacer()
            
            VStack {
                Text("\(coin.currentPrice)")
                    .font(.subheadline)
            }
        }
    }
}

#Preview {
    CoinRowView(coin: Coin.sample)
}
