//
//  EditProfileViewModel.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import Foundation
import _PhotosUI_SwiftUI
import SwiftUICore
import FirebaseFirestore;

@MainActor
class EditProfileViewModel: ObservableObject {
    @Published var user: User;
    @Published var selectedImage: PhotosPickerItem? {
        didSet {
            Task {await loadImage(fromItem: selectedImage)}
        }
    }
    
    @Published var profileImage: Image?;
    @Published var fullName: String = "";
    @Published var bio: String = "";
    
    init(user: User){
        self.user = user;
        
        if let fullName = user.fullName {
            self.fullName = fullName
        }
        
        if let bio = user.bio {
            self.bio = bio
        }
    }
    
    private var uiImage: UIImage?
    
    
    func loadImage(fromItem item: PhotosPickerItem?) async {
        guard let item = item else {return}
        
        guard let data = try? await item.loadTransferable(type: Data.self) else {return}
        guard let uiImage = UIImage(data: data) else {return}
        self.uiImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
    }
    
    func updateUserData() async throws {
        
        var data = [String: Any]();
        
        if let uiImagee = uiImage {
            let url = try await  ImageUploader.uploadImage(image: uiImagee)
            data["profileImageUrl"] = url
        }
        
        
        if !fullName.isEmpty && fullName != user.fullName {
            data["fullName"] = fullName
        }
        
        if !bio.isEmpty && bio != user.bio {
            data["bio"] = bio;
        }
        
        if !data.isEmpty {
            try await Firestore.firestore().collection("users").document(user.id).updateData(data)
        }
    }
}
