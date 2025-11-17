//
//  ProfileHeaderView.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import SwiftUI

struct ProfileHeaderView: View {
    
    var user : User?
    
    init(user: User?) {
        self.user = user
    }
    
    var body: some View {
        HStack(alignment : .top) {
            VStack(alignment : .leading, spacing: 12) {
                VStack(alignment : .leading, spacing: 4) {
                    // title, desc
                    Text(user?.fullName ?? "" )
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    Text(user?.username ?? "")
                        .font(.subheadline)
                    
                }
                // bio
                if let bio = user?.bio{
                    Text(bio)
                        .font(.footnote)
                }
                Text("2 followers").font(.caption).foregroundStyle(.gray)
                //                    Image("font_img").resizable().scaledToFit()
                
            }
            Spacer()
            // profile image
            CircularProfileImageView(img : "front_img",user : user)
            
        }
    }
}

#Preview {
    ProfileHeaderView(user : DeveloperPreview.shared.user)
}
