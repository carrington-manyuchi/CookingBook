//
//  LoginView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel = LoginViewModel()
    @EnvironmentObject var sessionManager: SessionManager
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Email")
                .font(.system(size: 15))
            
            TextField("Enter your email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(AuthTextFieldStyle())
            
            Text("Password")
                .font(.system(size: 15))
            
            PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)
            
            Button {
                sessionManager.sessionState = .loggedIn
            } label: {
                Text("Login")
                    .aligned(.center)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.green)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            HStack {
                Text("Don't have an account?")
                    .font(.system(size: 14))
                
                Button {
                    viewModel.presentRegisterView = true
                } label: {
                    Text("Register Now")
                        .font(.system(size: 14, weight: .semibold))
                }
            }
        }
        .fullScreenCover(isPresented: $viewModel.presentRegisterView, content: {
            RegisterView()
        })
        .padding(.horizontal)
    }
}

#Preview {
    LoginView()
        .environmentObject(SessionManager())
}

