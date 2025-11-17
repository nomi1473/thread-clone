//
//  ExploreView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ExploreView: View {
    
    @State var searchTxt = ""
    @StateObject var viewModel = ExploreViewModel()
    
    var body: some View {
        
        NavigationStack{
            ScrollView{
                LazyVStack{
                    ForEach(viewModel.user){ n in
                        NavigationLink(value : n){
                            SearchUserCell(user: n)
                        }
                    }
                }
            }
            .navigationDestination(for: User.self, destination: { user in
                ProfileView(user : user)
            })
            .searchable(text: $searchTxt,prompt: "Search")
            .navigationTitle("Search")
        }
    }
}

#Preview {
    ExploreView()
}
