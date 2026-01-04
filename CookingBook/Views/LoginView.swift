//
//  LoginView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct LoginView: View {
    @State var viewModel = LoginViewModel()
    @Environment(SessionManager.self) var sessionManager: SessionManager
    
    var body: some View {
        ZStack {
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
                    Task {
                        if let user = await viewModel.login() {
                            sessionManager.currentUser = user
                            sessionManager.sessionState = .loggedIn
                        }
                    }
                } label: {
                    Text("Login")
                }
                .buttonStyle(PrimaryButtonStyle())
                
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
            
            if viewModel.isLoading {
                LoadingComponentView()
            }
        }.alert("Error", isPresented: $viewModel.presentAlert) {
            
        } message: {
            Text(viewModel.errorMessage)
        }

    }
}

#Preview {
    LoginView()
        .environment(SessionManager())
}

