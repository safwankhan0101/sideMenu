//
//  sideMenuRowView.swift
//  sideMenu
//
//  Created by Apple Orchard on 16/12/2025.
//

import SwiftUI

struct sideMenuRowView: View {
    let option: sideMenuOptionModel
    @Binding var selectedOption: sideMenuOptionModel?
    
    private var isSelected: Bool {
       return selectedOption == option
    }
    var body: some View {
        HStack{
            Image(systemName: option.systemImage )
                .imageScale(.small)
             
            Text(option.title)
                .font(.subheadline)
            
            Spacer()
        }
        .padding(.leading)
        .foregroundStyle(isSelected ? .blue : .primary)
        .frame(width: 216,height: 44)
        .background(isSelected ? .blue.opacity(0.15) : .clear)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        
    }
}

#Preview {
    sideMenuRowView(option: .dashboard, selectedOption: .constant(.dashboard))
}
