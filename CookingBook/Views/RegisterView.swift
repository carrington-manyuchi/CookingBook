//
//  RegisterView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel: RegisterViewModel = .init()
    @Environment(\.dismiss) var dismiss
    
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

            Button {
                //MARK: - TODO - Login Button
            } label: {
                Text("Register")
                    .aligned(.center)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.green)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            HStack {
                Text("Already have an account?")
                    .font(.system(size: 14))
                
                Button {
                    dismiss()
                } label: {
                    Text("Login Now")
                        .font(.system(size: 14, weight: .semibold))
                }
            }
        }
        .padding(.horizontal)
        
    }
}

#Preview {
    RegisterView()
}

