//
//  LoginViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import Foundation
import SwiftUI


class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var showPassword: Bool = false
    
    @Published var presentRegisterView: Bool = false
    
    
}

 
