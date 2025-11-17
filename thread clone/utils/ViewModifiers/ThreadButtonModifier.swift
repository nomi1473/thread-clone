//
//  ThreadButtonModifier.swift
//  thread clone
//
//  Created by Admin on 10/07/2024.
//

import SwiftUI

struct ThreadButtonModifier : ViewModifier{
    
    func body(content : Content) -> some View{
        if #available(iOS 16.0, *) {
            content
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .frame(width: 350, height: 44)
                .background(.black)
                .cornerRadius(8)
        } else {
            content
                .font(.subheadline)
                .font(.system(size: 20,weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 350, height: 44)
                .background(.black)
                .cornerRadius(8)
            // Fallback on earlier versions
        }
    }
}

