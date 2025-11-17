//
//  FeedViewModel.swift
//  thread clone
//
//  Created by Admin on 06/08/2024.
//

import Foundation

class FeedViewModel : ObservableObject{
    
    
    @Published var threads = [Thread]()
  
//    @MainActor
    init(){
        Task{
           try await fetchThreads()
        }
    }
    
    @MainActor
    func fetchThreads() async throws {
        self.threads =   try await ThreadService.fetchThreads()
        try await fetchUserDataForThreads()
    }
    
    @MainActor
    func fetchUserDataForThreads() async throws{
        for i in 0 ..< threads.count{
            let thread = threads[i]
            let ownerUid = thread.ownerUid
            
            let threadUser = try await UserService.fetchUser(withUid: ownerUid)
            threads[i].user = threadUser
        }
    }
}
