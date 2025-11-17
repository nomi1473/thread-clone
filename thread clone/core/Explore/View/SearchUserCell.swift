//
//  SearchUserCell.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct SearchUserCell: View {
    
    var user : User
    var body: some View {
        
            VStack{
            UserCell(user: user)
                Divider()

                
            }
            
    }
}

#Preview {
    SearchUserCell(user : DeveloperPreview.shared.user)
}
