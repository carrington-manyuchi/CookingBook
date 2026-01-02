//
//  SesssionManager.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import Foundation

class SessionManager: ObservableObject {
    @Published var sessionState: SessionState = .loggedIn
}
