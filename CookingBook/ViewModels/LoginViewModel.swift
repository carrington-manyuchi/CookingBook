//
//  LoginViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

@Observable
class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var showPassword: Bool = false
    var presentRegisterView: Bool = false    
}

 
