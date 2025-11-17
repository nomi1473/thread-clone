//
//  ProfileView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ProfileView: View {
    //    @StateObject var viewmodel = ProfileViewModel()

    
    let user : User
    
    
    
    var body: some View {
        //        NavigationStack{
        ScrollView(showsIndicators : false){
            
            
            VStack(spacing : 20) {
                ProfileHeaderView(user : user)
                
                // follow buttom
                Button("Follow"){
                    
                }.font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(width : 360, height: 35).foregroundStyle(.white).background(.black)
                    .cornerRadius(7)
                
                
                // user content lsit
                
                UserContentListView(user : user)
                
             }
            
        }
        .navigationBarTitleDisplayMode(.inline)
        .padding()
        //        }
    }
}

#Preview {
    ProfileView(user : DeveloperPreview.shared.user)
}
