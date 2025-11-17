//
//  EditProfileViewModel.swift
//  thread clone
//
//  Created by Admin on 02/08/2024.
//


import SwiftUI
import Foundation
import PhotosUI

class EditProfileViewModel : ObservableObject {
    
    @Published var selected : PhotosPickerItem? {
        didSet { Task { await loadImage() }}
    }
    
    @Published var profileImage : Image?
    var uiImage : UIImage?
    
    func updateUserData() async throws{
       
        try await updateProfileImage()
        
        
        
    }
  
    @MainActor
    func loadImage() async{
        guard let item = selected else { return}
        
        guard let data  = try? await item.loadTransferable(type: Data.self) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        self.uiImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
    }
    
    func updateProfileImage() async throws{
        guard let image = self.uiImage else { return }
        guard let imageUl = try? await ImageUpLoader.uploadImage(image) else { return }
        try await UserService.shared.updateUserProfileImage(withImageUrl: imageUl)
    }
    
}
