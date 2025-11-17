//
//  UserCell.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct UserCell: View {
    
    var user : User
    
    var body: some View {
        
            VStack{
                HStack(alignment: .top,spacing: 12){
                    CircularProfileImageView(img : "front_img",user: user)
//                    Image(T##resource: ImageResource##ImageResource)
//
                    
                    VStack(alignment : .leading,spacing: 0){
                        HStack(){
                            Text(user.username)
                                .font(.footnote)
                                .fontWeight(.semibold)
                                           Spacer()     }
                        
                        Text(user.fullName)
                            .font(.footnote)
//                            .font(.footnote).multilineTextAlignment(/*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/)
                        
                    }
                    Button{
                        
                    } label: {
                        Text("Follow").font(.subheadline).fontWeight(.semibold).foregroundStyle(.black).frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 32)
                    }.overlay{
                        RoundedRectangle(cornerRadius: 10).stroke( Color(.systemGray4),lineWidth: 1)
                    }
                        
                    .padding(.top,5)
                }
//                Divider()

                
            }
            
            .padding(/*@START_MENU_TOKEN@*/10/*@END_MENU_TOKEN@*/)    }
}

#Preview {
    UserCell(user: DeveloperPreview.shared.user)
//    UserCell(user: User(id: "", fullName: "", email: "", username: ""))
}
