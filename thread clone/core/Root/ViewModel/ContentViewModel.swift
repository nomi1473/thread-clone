//
//  ContentViewModel.swift
//  thread clone
//
//  Created by Admin on 24/07/2024.
//

import Foundation
import Combine
import Firebase

class ContentViewModel : ObservableObject{
    
    @Published var userSession : FirebaseAuth.User?
    var cancelable = Set<AnyCancellable>()
    
    init() {
        setUpSubscribers()
    }
    func setUpSubscribers(){
        AuthService.shared.$userSession.sink{ [weak self] userSesion in
            self?.userSession = userSesion
            
        }.store(in: &cancelable)
    }
}

