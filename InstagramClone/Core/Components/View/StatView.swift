//
//  StatView.swift
//  InstagramClone
//
//  Created by CP on 05/11/2025.
//

import SwiftUI

struct StatView: View {
    let value: Int;
    let title: String;
    
    var body: some View {
        VStack {
            Text("\(value)")
                .font(.subheadline)
                .fontWeight(.semibold)
            
            Text(title)
                .font(.footnote)
        }.frame(width: 76)
    }
}


#Preview {
    StatView(value: 3, title: "Following")
}
