//
//  Service.swift
//  thread clone
//
//  Created by Admin on 23/07/2024.
//

import Foundation
import Firebase
import FirebaseFirestoreSwift

class AuthService{
    
    @Published var userSession : FirebaseAuth.User?
    
    static let shared = AuthService()
    
    init(){
        self.userSession = Auth.auth().currentUser
    }
    
    @MainActor
    func login(withEmail email : String, password  : String) async throws{
        do{
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            userSession = result.user
            try await UserService.shared.fetchCurrentUser()
            print("DEBUG: Created user \(result.user.uid)")
            
        }catch{
            print(error.localizedDescription)
        }
    }
    @MainActor
    func createUser(withEmail email : String, password  : String, fullName  : String,  userName : String) async throws{
        do{
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            userSession = result.user
            print("DEBUG: Created user \(result.user.uid)")
          try await uploadUserDate(withEmail: email, fullName: fullName, userName: userName, id: result.user.uid)
            
        }catch{
            print(error.localizedDescription)
        }
    }
    
    func signOut(){
        
        try? Auth.auth().signOut()
        self.userSession = nil
        UserService.shared.reset()
        
    }
    
    @MainActor
    func uploadUserDate(withEmail email : String, fullName  : String,  userName : String, id : String) async throws{
        
        let user = User(id: id, fullName: fullName, email: email, username: userName)
        guard let userData = try? Firestore.Encoder().encode(user) else {return }
        try await Firestore.firestore().collection("users").document(id).setData(userData)
        UserService.shared.currentUser = user
        
    }
}
