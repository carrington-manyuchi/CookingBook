//
//  RegisterView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel: RegisterViewModel = .init()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Username")
                .font(.system(size: 15))
            
            TextField("Enter your username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .textFieldStyle(AuthTextFieldStyle())
            
            Text("Email")
                .font(.system(size: 15))
            
            TextField("Enter your email", text: $viewModel.email)
                .textInputAutocapitalization(.never)
                .textFieldStyle(AuthTextFieldStyle())
            
            Text("Password")
                .font(.system(size: 15))
            
            PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)        
        }
        .padding(.horizontal)
    }
}

#Preview {
    RegisterView()
}

