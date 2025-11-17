//
//  UserContentListView.swift
//  thread clone
//
//  Created by Admin on 29/07/2024.
//

import SwiftUI

struct UserContentListView: View {
    @StateObject var viewModel : UserContentListViewModel
    @State var selectedFliter : ProfileThreadFilter = .threads
    @Namespace var animation
    
    var filterBarWidth : CGFloat{
        let count  = CGFloat(ProfileThreadFilter.allCases.count)
        return UIScreen.main.bounds.width / count - 20
    }
    
    init(user : User){
        self._viewModel = StateObject(wrappedValue: UserContentListViewModel(user: user))
    }
    
    var body: some View {
        VStack{
            HStack{
                ForEach(ProfileThreadFilter.allCases) { filter in
                    VStack{
                        Text(filter.title)
                            .font(.subheadline)
                            .fontWeight(selectedFliter == filter ? .semibold : .regular)
                        
                        
                        if selectedFliter==filter {
                            Rectangle().foregroundStyle(.black)
                                .frame(width: filterBarWidth, height: 1)
                                .matchedGeometryEffect(id: "item", in: animation)
                        }
                        else{
                            Rectangle().foregroundStyle(.white)
                                .frame(width: filterBarWidth, height: 1)
                        }
                        
                        
                    }
                    .onTapGesture {
                        withAnimation(.spring()) {
                            selectedFliter = filter
                            
                        }
                        
                    }
                    
                }
            }
            LazyVStack{
                ForEach(viewModel.threads){ t in
                    ThreadCell(thread: t)
                }
            }
        }
        .padding(.vertical)
    }
}

#Preview {
    UserContentListView(user : DeveloperPreview.shared.user)
}
