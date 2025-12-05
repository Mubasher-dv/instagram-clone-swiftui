//
//  CircularProfileImageView.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import SwiftUI
import Kingfisher

enum ProfileImageSize {
    case xsmall
    case small
    case medium
    case large
    
    var dimension: CGFloat {
        switch self {
        case .xsmall:
            return 40
        case .small:
            return 48
        case .medium:
            return 64
        case .large:
            return 80
        }
    }
}

struct CircularProfileImageView: View {
    let user: User?;
    let size: ProfileImageSize?
    
    var body: some View {
        if let image = user?.profileImageUrl {
            KFImage(URL(string: image))
                .resizable()
                .scaledToFill()
                .frame(width: size?.dimension, height: size?.dimension)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: size?.dimension, height: size?.dimension)
                .clipShape(Circle())
                .foregroundStyle(Color(.systemGray6))
        }
    }
}

#Preview {
    CircularProfileImageView(user: User.MOCK_USER[1], size: .large)
}
