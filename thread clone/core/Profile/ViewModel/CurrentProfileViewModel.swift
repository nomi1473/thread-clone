//
//  CurrentProfileViewModel.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import Foundation
import Combine
import SwiftUI
import PhotosUI

class CurrentProfileViewModel : ObservableObject{
    
    @Published var currentUser : User?
    @Published var selected : PhotosPickerItem?{
        didSet{
            Task{
                await loadImg()
            }
        }
    }
    @Published var profileImage : Image?
    private var cancellables = Set<AnyCancellable>()
    
    init(){
        setUpSubscribers()
    }
    
    func setUpSubscribers(){
        UserService.shared.$currentUser.sink { [weak self] user in
            self?.currentUser = user
//            print("DEBUG: user in view model \(self?.currentUser)")
        }.store(in: &cancellables)
    }
    
    
    func loadImg() async{
        guard let item = selected else { return}
        
        guard let data  = try? await item.loadTransferable(type: Data.self) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        self.profileImage = Image(uiImage: uiImage)
        
    }
}

