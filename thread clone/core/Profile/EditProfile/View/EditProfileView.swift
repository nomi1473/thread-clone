//
//  EditProfileView.swift
//  thread clone
//
//  Created by Admin on 15/07/2024.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    @State var bio = ""
    @State var link = ""
    @State var isPrivateProfile = false
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel  = EditProfileViewModel()
    let user : User
//    @EnvironmentObject var view
    
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color(.systemGroupedBackground)
                    .edgesIgnoringSafeArea([.bottom,.horizontal])
                
                VStack{
                    // name and profile image
                    HStack{
                        VStack(alignment : .leading,spacing: 0){
                            Text("Name").fontWeight(.semibold)
                            Text(user.fullName)
                            
                        }
                        .font(.footnote)
                        Spacer()
                        PhotosPicker(selection : $viewModel.selected){
                            if let img = viewModel.profileImage{
                                img.resizable().scaledToFill()
                                    .frame(width : 40, height : 40)
                                    .clipShape(Circle())
//                                    .foregroundStyle(Color.blue)
                            }
                            else{
                                CircularProfileImageView(img: "front_img",user : user)
                            }
                        }
//                        CircularProfileImageView(img: "front_img")
                    }
                    Divider()
                    
                    // bio field
                    
                    VStack(alignment : .leading,spacing: 4){
                        Text("Bio").fontWeight(.semibold)
                        
                        TextField("Enter you bio..." , text: $bio, axis: .vertical)
                    }
                    .font(.footnote)
                    Divider()
                    // link field
                    
                    VStack(alignment : .leading,spacing: 4){
                        Text("Link").fontWeight(.semibold)
                        
                        TextField("Add Link..." , text: $link)
                    }
                    .font(.footnote)
                    Divider()
                    
                    // private profile view
                    
                Toggle("Private Profile", isOn: $isPrivateProfile)
                    Divider()

                    
                }
                .font(.footnote)
                .padding()
                .background(.white)
                .cornerRadius(10)
                .overlay{
                    RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4), lineWidth: 1)
                }
                .padding()
                
            }
            // navigation  details
            .navigationTitle("Edit Profile").navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel"){
                        dismiss()
                    }
                    .font(.subheadline).foregroundStyle(.black)
                
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done"){
                        Task{
                            try await viewModel.updateUserData()
                            dismiss()
                        }
                    }.font(.subheadline).fontWeight(.semibold).foregroundStyle(.black)
                
                }
            }
        }
    }
}

#Preview {
    EditProfileView(user : DeveloperPreview.shared.user)
}
