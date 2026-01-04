//
//  HomeViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI
import FirebaseAuth

@Observable
class HomeViewModel {
    var showSignOutAlert: Bool = false
    var showAddRecipeView = false
    
    func signOut() -> Bool {
        do {
            try Auth.auth().signOut()
            return true
        } catch {
            print("Error signing out: \(error)")
            return false
        }
    }
}
