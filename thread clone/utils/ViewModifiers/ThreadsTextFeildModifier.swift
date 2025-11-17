//
//  ThreadsTextFeildModifier.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI


struct ThreadsTextFeildModifier : ViewModifier{
    
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal,24)
    }
}
