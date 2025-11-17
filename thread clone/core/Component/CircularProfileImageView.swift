//
//  CircularProfileImageView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI
import Kingfisher

struct CircularProfileImageView: View {
    var img : String?
    
    var user : User?
    
   
    var body: some View {
       
        if let imageUrl = user?.profileImageUrl {
            KFImage(URL(string: imageUrl)).resizable().scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
        }
        else{
            Image(systemName: "person.circle.fill").resizable().scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle()).foregroundStyle(Color(.systemGray4))
            
        }
        
    }
}

#Preview {
    CircularProfileImageView(img : "font_img")
}
