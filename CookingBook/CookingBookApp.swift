//
//  CookingBookApp.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

@main
struct CookingBookApp: App {
    @StateObject var sessionManager = SessionManager()
    
    var body: some Scene {
        WindowGroup {
            switch sessionManager.sessionState {
            case .loggedIn:
                HomeView()
                    .environmentObject(sessionManager)
                
            case .loggedOut:
                LoginView()
                    .environmentObject(sessionManager)
            }
        }
    }
}
