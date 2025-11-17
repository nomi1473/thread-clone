//
//  ThreadCreatedView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ThreadCreatedView: View {
    @Environment(\.dismiss) var dismiss
//    @State var threadTxt = ""
    
    private var user : User?{
        return UserService.shared.currentUser
    }
    
    @StateObject var viewModel = ThreadCreationViewModel()
    var body: some View {
        NavigationStack{
            VStack{
                HStack(alignment : .top){
                    CircularProfileImageView(user: user)
                    
                    VStack(alignment : .leading,spacing: 0){
                        Text(user?.username ?? "nomi_dev").fontWeight(.semibold)
                        TextField("Start a thread...", text: $viewModel.caption,axis: .vertical)
                    }.font(.footnote)
                    
                    Spacer()
                    
                    if !viewModel.caption.isEmpty{
                        
                        Button{
                            viewModel.caption = ""
                        } label: {
                            Image(systemName: "xmark")
                                .resizable().frame(width : 12, height: 12)
                                .foregroundStyle(.gray)
                        }
                    }

                }
                Spacer()
//                .padding(.top,40)
//                .padding(.horizontal,10)   
            }
            .padding()
            // toolbar views
            .toolbar{
                ToolbarItem(placement : .navigationBarLeading){
                    Button("Cancel"){
                        dismiss()
                    }
                    .font(.subheadline)
                    .foregroundStyle(.black)
                }
                ToolbarItem(placement : .navigationBarTrailing){
                    Button("Post"){
                        Task {
                            try await viewModel.uploadThread()
                            dismiss()
                        }
                    }
                    .opacity(viewModel.caption.isEmpty ? 0.5 : 1)
                    .disabled(viewModel.caption.isEmpty)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                }
            }
            .navigationTitle("New Thread")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ThreadCreatedView()
}
