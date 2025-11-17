//
//  Registration.swift
//  thread clone
//
//  Created by Admin on 23/07/2024.
//

import Foundation

 /**
  
  obserable object means that when we create object of that class is any change happen in this class os observerd by swiftui view and it update accordiringly
  
  */
class RegistrationViewModel : ObservableObject{
    
    
    @Published var email = ""
    @Published var password = ""
    @Published var fullName = ""
    @Published var userName = ""
    
    @MainActor
    func createUser() async throws{
       try await AuthService.shared.createUser(withEmail: email, password: password, fullName: fullName, userName: userName)
    }
}
