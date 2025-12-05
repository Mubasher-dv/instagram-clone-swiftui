//
//  ImageUploader.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import Foundation
import UIKit
import FirebaseStorage

struct ImageUploader {
    static func uploadImage(image: UIImage) async throws -> String? {
        guard let image = image.jpegData(compressionQuality: 0.5) else { return nil };
        let fileName = UUID().uuidString;
        let ref = Storage.storage().reference(withPath: "/profile_images/\(fileName)")
        
        do {
            let _ = try await ref.putDataAsync(image)
            let url = try await ref.downloadURL()
            return url.absoluteString;
        } catch  {
            print("DEBUG : in image uploader: \(error.localizedDescription)")
            return nil
        }
    }
}
