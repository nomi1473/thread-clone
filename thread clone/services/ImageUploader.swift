//
//  ImageUploader.swift
//  thread clone
//
//  Created by Admin on 02/08/2024.
//

import Foundation
import Firebase
import FirebaseStorage


struct ImageUpLoader{
    static func uploadImage(_ img : UIImage) async throws -> String? {
        guard let imageData = img.jpegData(compressionQuality: 0.25) else { return nil}
        let fileName = NSUUID().uuidString
        let storageRef = Storage.storage().reference(withPath: "/profile_images/\(fileName)")
        
        do {
            let _ = try await storageRef.putDataAsync(imageData)
            let url = try await storageRef.downloadURL()
            return url.absoluteString
        }catch{
            print(error.localizedDescription)
            return nil
        }
                
    }
}
