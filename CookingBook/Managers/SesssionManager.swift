//
//  SesssionManager.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import Foundation
import FirebaseAuth
import FirebaseCore

@Observable
class SessionManager {
    var sessionState: SessionState = .loggedOut
    var currentUser: User?
    
    init() {
        if FirebaseApp.allApps == nil {
            FirebaseApp.configure()
        }
        sessionState = Auth.auth().currentUser != nil ? .loggedIn : .loggedOut
    }
}
