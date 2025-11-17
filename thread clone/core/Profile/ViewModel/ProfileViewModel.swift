//
//  ProfileViewModel.swift
//  thread clone
//
//  Created by Admin on 25/07/2024.
//

import Foundation
import Combine


class ProfileViewModel : ObservableObject{
    
    @Published var currentUser : User?
    private var cancellables = Set<AnyCancellable>()
    
    init(){
        setUpSubscribers()
    }
    
    func setUpSubscribers(){
        UserService.shared.$currentUser.sink { [weak self] user in
            self?.currentUser = user
            if let currentUser = self?.currentUser {
                print("DEBUG: user in view model \(currentUser)")}
        }.store(in: &cancellables)
    }
}
