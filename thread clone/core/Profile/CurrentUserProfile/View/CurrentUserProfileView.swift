//
//  CurrentUserProfileView.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import SwiftUI

struct CurrentUserProfileView: View {
//    var body: some View {
    @StateObject var viewmodel = CurrentProfileViewModel()
    @State var showEditProfile = false
 
    var currentUser : User? {
        return viewmodel.currentUser
    }
        var body: some View {
            NavigationStack{
                ScrollView(showsIndicators : false){
                    
                    
                    VStack(spacing : 20) {
//                        if let user = currentUser{
                            ProfileHeaderView(user: currentUser)
//                        }
                        
                        // follow buttom
                        Button("Edit Profile"){
                            showEditProfile.toggle()
                        }.font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width : 360, height: 35).foregroundStyle(.black).background(.white)
                            .cornerRadius(7)
                            .overlay{
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(.systemGray), lineWidth: 1)
                            }
                        
                        // user content lsit
                        if let user = currentUser{
                            UserContentListView(user : user)
                        }
                
                        
                    }
                    
                }
            
                .padding()
                .sheet(isPresented: $showEditProfile, content: {
                    if let user  = currentUser {
                        EditProfileView(user: user)
                    }
                })
                .toolbar{
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button{
                            AuthService.shared.signOut()
                        } label: {
                            Image(systemName: "line.3.horizontal")
                        }
                    }
                }
            }
//        }
    }
}

#Preview {
    CurrentUserProfileView()
}
