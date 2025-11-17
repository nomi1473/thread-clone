//
//  PreviewProvider.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import Foundation
import SwiftUI
import Firebase


class DeveloperPreview{
    
    static let shared = DeveloperPreview()
    let user = User(id: NSUUID().uuidString, fullName: "Niman Kha", email: "nima@gmail.com", username: "niman.dev")
    
    let thread = Thread.init(ownerUid: "123", caption: "sfdf", timestamp: Timestamp(), likes: 0)
}
