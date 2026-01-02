//
//  RegisterViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI

class RegisterViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var showPassword = false
}
