//
//  UserService.swift
//  thread clone
//
//  Created by Admin on 25/07/2024.
//

import Foundation
import Firebase
import FirebaseFirestoreSwift

class UserService {
    
    @Published var currentUser : User?
    
    static let shared = UserService()
    init(){
        Task{
          try await fetchCurrentUser()
        }
    }
    
    @MainActor
    func fetchCurrentUser() async throws{
        
        guard let uid  = Auth.auth().currentUser?.uid else { return }
        let snapShot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        let user = try snapShot.data(as: User.self)
        currentUser = user
        print("DEBUG: iser is \(user) ")
    }
    
    func reset(){
        self.currentUser = nil
    }
    
    static func fetchUsers() async throws -> [User] {
        guard let uid = Auth.auth().currentUser?.uid else  { return[] }
        let snapShot = try await Firestore.firestore().collection("users").getDocuments()
        let users = snapShot.documents.compactMap( { try? $0.data(as : User.self)})
        return users.filter({$0.id != uid})
    }
    
    @MainActor
    func updateUserProfileImage(withImageUrl imageUrl : String) async throws{
        guard let currentUid = Auth.auth().currentUser?.uid else { return }
        try await Firestore.firestore().collection("users").document(currentUid).updateData([
            "profileImageUrl" : imageUrl])
        self.currentUser?.profileImageUrl = imageUrl
        
    }
    
    
    static func fetchUser(withUid uid : String) async throws -> User {
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        return try snapshot.data(as : User.self)
    }
    
}
