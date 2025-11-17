//
//  ThreadCell.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ThreadCell: View {
    
    var thread : Thread
    
    var body: some View {
        VStack{
            HStack(alignment: .top,spacing: 12){
                CircularProfileImageView(user: thread.user)
//                Image(.frontImg)
//                    .resizable()
//                    .scaledToFill()
//                    .frame(width: 40,height: 40)
//                    .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
//                
                
                VStack(alignment : .leading){
                    HStack{
                        Text(thread.user?.username ?? "nomi_dev")
                            .font(.footnote)
                            .fontWeight(.semibold)
                        Spacer()
                        Text("10m")
                            .font(.caption)
                            .foregroundStyle(Color(.systemGray3))
                        Button{
                            
                        } label: {
                            Image(systemName: "ellipsis")
                                .foregroundStyle(Color(.darkGray))
                        }
                    }
                    Text(thread.caption)
                        .font(.footnote).multilineTextAlignment(/*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/)
                    
                    HStack(spacing : 14){
                        
                        Button{
                            
                        } label: {
                            Image(systemName: "heart").foregroundStyle(.black)
                        }
                        Button{
                            
                        } label: {
                            Image(systemName: "bubble.right").foregroundStyle(.black)
                        }
                        Button{
                            
                        } label: {
                            Image(systemName: "arrow.rectanglepath").foregroundStyle(.black)
                        }
                        Button{
                            
                        } label: {
                            Image(systemName: "paperplane").foregroundStyle(.black)
                        }
                        
                        .padding(.vertical,8)
                    }
                }
            }
            Divider()

            
        }
        
        .padding(/*@START_MENU_TOKEN@*/10/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ThreadCell(thread: DeveloperPreview.shared.thread)
}
