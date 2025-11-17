//
//  User.swift
//  thread clone
//
//  Created by Admin on 25/07/2024.
//

import Foundation


struct User : Identifiable, Codable, Hashable{
    
    let id : String
    let fullName : String
    let email : String
    let username : String
    var profileImageUrl : String?
    var bio : String?
}
