//
//  ThreadsTabView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ThreadsTabView: View {
    @State var selectedTab = 0
    @State var showCreateThread = false
    
    var body: some View {
        TabView(selection : $selectedTab){
            FeedView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                        .environment(\.symbolVariants,selectedTab == 0 ? .fill : .none)
                }
                .onAppear{ selectedTab = 0}
                .tag(0)
            
            
            
                ExploreView()
                    .tabItem {
                        Image(systemName:"magnifyingglass")
                            .environment(\.symbolVariants,selectedTab == 1 ? .fill : .none)
                    }
                    .onAppear{ selectedTab = 1}
                    .tag(1)
            
            
               Text("")
                    .tabItem {
                        Image(systemName: "plus")
                            .environment(\.symbolVariants,selectedTab == 2 ? .fill : .none)
                    }
            
            .onAppear{ selectedTab = 2}
            .tag(2)
            
            
                ActivityView()
                    .tabItem {
                        Image(systemName: selectedTab == 3 ? "heart.fill" : "heart")
                            .environment(\.symbolVariants,selectedTab == 3 ? .fill : .none)
                    }
            
            .onAppear{ selectedTab = 3}
            .tag(3)
            
               CurrentUserProfileView()
                    .tabItem {
                        Image(systemName: selectedTab == 4 ? "person.fill" : "person")
                            .environment(\.symbolVariants,selectedTab == 4 ? .fill : .none)
                    }
            
            .onAppear{ selectedTab = 4}
            .tag(4)
        }
        .tint(.black)
        .onChange(of: selectedTab){ oldValue , newValue in
            showCreateThread = selectedTab == 2
        }
        .sheet(isPresented: $showCreateThread, onDismiss: {
            selectedTab = 0
        }, content: {
            ThreadCreatedView()
        })
//        .sheet(isPresented: .constant(selectedTab == 2), onDismiss : {
//         selectedTab = 0
//        },content: {
//            ThreadCreatedView()
//        })
    }
}

#Preview {
    ThreadsTabView()
}
