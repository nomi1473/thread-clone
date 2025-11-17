//
//  LoginView.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct LoginView: View {
    
    
    @StateObject var viewModel = LoginViewModel()
    var body: some View {
        NavigationStack{
            VStack{
                Spacer()
                Image(.threads).resizable().scaledToFit()
                    .frame(width: 120,height: 120)
                    .padding()
                VStack{
                
                    TextField("Enter you email",text : $viewModel.email)
                        .autocapitalization(/*@START_MENU_TOKEN@*/.none/*@END_MENU_TOKEN@*/)
                        .modifier(ThreadsTextFeildModifier())
                    
                    SecureField("Enter you password", text: $viewModel.password)   .modifier(ThreadsTextFeildModifier())
                }
                
                NavigationLink{
                    Text("forget password detail")
                } label : {
                    Text("ForgetPassword?")
                        .font(.footnote)
                        .fontWeight(.bold)
                        .padding(.trailing,28)
                        .foregroundStyle(.black)
                        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/,alignment: .trailing)
                        .padding(.vertical)
                }
                
                Button{
                    Task{
                        try await viewModel.createUser()
                    }
                } label: {
                    Text("Login")
                        .modifier(ThreadButtonModifier())
                        
                        
                }
                
                Spacer()
                Divider()
                NavigationLink{
                    RegistrationView()
                        .navigationBarBackButtonHidden()
                } label: {
                    HStack(spacing  : 3){
                        Text("Don't have an account?")
                        Text("Sign Up").fontWeight(.semibold)
                    }
                    .font(.footnote)
                    .foregroundStyle(.black)
                }
                .padding(.vertical,16)
                
            }
            
        }
    }
}

#Preview {
    LoginView()
}
