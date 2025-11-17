//
//  ContentView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        Group{
            if viewModel.userSession != nil {
                ThreadsTabView()
            }
            else{
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
}
