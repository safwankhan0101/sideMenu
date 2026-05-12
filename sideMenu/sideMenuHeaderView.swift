//
//  sideMenuHeaderView.swift
//  sideMenu
//
//  Created by Apple Orchard on 16/12/2025.
//

import SwiftUI

struct sideMenuHeaderView: View {
    var body: some View {
        HStack{
            Image(systemName: "person.circle.fill")
                .imageScale(.large)
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(Color.blue)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.vertical)
            VStack(alignment: .leading, spacing: 6) {
                Text("safwan khan")
                    .font(.headline)
                
                Text("safwankhan010101@gmail.com")
                    .font(.footnote
                          
            )
            }
        }
    }
}

#Preview {
    sideMenuHeaderView()
}
