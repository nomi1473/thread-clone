//
//  ContentListViewModel.swift
//  thread clone
//
//  Created by Admin on 06/08/2024.
//

import Foundation

@MainActor
class UserContentListViewModel : ObservableObject {
    
    @Published var threads = [Thread]()
    
    let user : User
    
    init(user : User){
        self.user = user
        Task {
            try await fetchUserThreads()
        }
    }
    
    func fetchUserThreads() async throws {
        self.threads = try await ThreadService.fetchUserThreads(uid: user.id)
        print("new threads")
        print("thread count are  : \(threads.count)")
        
    }
    
}
