//
//  RegistrationView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct RegistrationView: View {
    
    @StateObject var viewModel = RegistrationViewModel()
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack{
            Spacer()
            Image(.threads).resizable().scaledToFit()
                .frame(width: 120,height: 120)
                .padding()
            VStack{
                
                TextField("Enter you email",text : $viewModel.email)
                    .autocapitalization(/*@START_MENU_TOKEN@*/.none/*@END_MENU_TOKEN@*/)
                    .modifier(ThreadsTextFeildModifier())
                
                SecureField("Enter you password", text: $viewModel.password)
                    .modifier(ThreadsTextFeildModifier())
                
                TextField("Enter you full name",text : $viewModel.fullName)
                    .modifier(ThreadsTextFeildModifier())
                
                TextField("Enter you username",text : $viewModel.userName)
                    .autocapitalization(.none)
                    .modifier(ThreadsTextFeildModifier())
            }
            
            Button{
                Task{
                  try await viewModel.createUser()
                }
            } label: {
                Text("Sign up")
                    .modifier(ThreadButtonModifier())
                    .padding(.top,20)
                    
                    
            }
            
            Spacer()
            Divider()
            Button{
                dismiss()
            } label: {
                HStack(spacing  : 3){
                    Text("Already have an account?")
                    Text("Sign in").fontWeight(.semibold)
                }
                .font(.footnote)
                .foregroundStyle(.black)
            }
            .padding(.vertical,16)

        }
    }}

#Preview {
    RegistrationView()
}
