//
//  ThreadCreationViewModel.swift
//  thread clone
//
//  Created by Admin on 05/08/2024.
//

import Foundation
import Firebase

class ThreadCreationViewModel : ObservableObject{
    
    @Published var caption = ""
    
    
    func uploadThread() async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let thread = Thread(ownerUid: uid, caption: caption, timestamp: Timestamp(), likes: 0)
        try await ThreadService.uploadThread(thread)
    }
}
