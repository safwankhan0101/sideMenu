//
//  sideMenuView.swift
//  sideMenu
//
//  Created by Apple Orchard on 16/12/2025.
//

import SwiftUI

struct sideMenuView: View {
    @Binding var isShowing: Bool
    @State private var selectedOption: sideMenuOptionModel?
    @Binding var selectedTab: Int
    var body: some View {
        ZStack{
            if isShowing{
                Rectangle()
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture { isShowing.toggle() }
                
                HStack{
                    VStack(alignment: .leading,spacing: 20)   {
                        sideMenuHeaderView()
                        
                        VStack{
                            ForEach(sideMenuOptionModel.allCases){ option in
                                Button(action: {
                                    selectedOption = option
                                    selectedTab = option.rawValue
                                }, label: {
                                    sideMenuRowView(option: option, selectedOption: $selectedOption)
                                })
                            }
                        }
                        Spacer()
                    }
                    .frame(width: 270, alignment: .leading)
                    .padding()
                    .background(Color.white)
                    Spacer()
                }
                .transition(.move(edge: .leading))
            }
        }
   
        .animation(.easeInOut, value: isShowing)
    }
}

#Preview {
    sideMenuView(isShowing: .constant(true), selectedTab: .constant(0))
}
