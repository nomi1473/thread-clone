//
//  ExploreViewModel.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import Foundation


class ExploreViewModel : ObservableObject{
    
    @Published var user = [User]()
    
    init(){
        Task { try await fetchUsers()}
    }
    
    @MainActor
    func fetchUsers() async throws {
        self.user = try await UserService.fetchUsers()
    }
    
    
}
