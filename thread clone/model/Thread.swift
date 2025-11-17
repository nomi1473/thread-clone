//
//  Thread.swift
//  thread clone
//
//  Created by Admin on 05/08/2024.
//

import Foundation
import Firebase
import FirebaseFirestoreSwift

struct Thread : Identifiable, Codable{
    @DocumentID var threadId : String?
    
    let ownerUid : String
    let caption : String
    let timestamp : Timestamp
    var likes : Int
    
    var id : String {
        return threadId ?? NSUUID().uuidString
    }
    
    var user : User?
    
    
}

