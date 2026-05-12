//
//  sideMenuOptionModel.swift
//  sideMenu
//
//  Created by Apple Orchard on 16/12/2025.
//

import Foundation

enum sideMenuOptionModel: Int, CaseIterable {
    case dashboard
    case performance
    case profile
    case search
    case notification
   
    
    var title: String {
        switch  self {
        case .dashboard:
            return "Dashboard"
        case .performance:
            return "performance"
        case .profile:
            return "Profile"
        case .search:
            return "search"
        case .notification:
            return "notification"
        }
    }
    
    var systemImage: String {
        switch  self {
        case .dashboard:
            return "filemenu.and.cursorarrow"
        case .performance:
            return "chart.bar"
        case .profile:
            return "person"
        case .search:
            return "magnifyingglass"
        case .notification:
            return "bell"
        }
    }
}

extension  sideMenuOptionModel: Identifiable {
    var id: Int {
        return self.rawValue
    }
}
