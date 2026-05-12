//
//  ContentView.swift
//  sideMenu
//
//  Created by Apple Orchard on 16/12/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var showMenu = false
    @State private var selectedTab = 1
  
    var body: some View {
        NavigationStack{
            ZStack {
                TabView(selection: $selectedTab) {
                    
                    Text("Dashboard")
                        .tag(0)
                    
                    Text("performance")
                        .tag(1)
                    
                    Text("profile")
                        .tag(2)
                    
                    Text("setting")
                        .tag(3)
                    
                    Text("Notification")
                        .tag(4)
                    
                }
                sideMenuView(isShowing: $showMenu, selectedTab: $selectedTab)
            }
            .toolbar(showMenu ? .hidden : .visible, for: .navigationBar)
            .navigationTitle("home")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        showMenu.toggle()
                    }, label: {
                        Image(systemName: "line.3.horizontal")
                    })
                }
            }
        }
    }
}
#Preview {
    ContentView()
}
