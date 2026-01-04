//
//  RegisterView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct RegisterView: View {
    @State var viewModel = RegisterViewModel()
    @Environment(SessionManager.self) var sessionManager: SessionManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading) {
                Text("Username")
                    .font(.system(size: 15))
                
                TextField("Enter your username", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(AuthTextFieldStyle())
                
                Text("Email")
                    .font(.system(size: 15))
                
                TextField("Enter your email", text: $viewModel.email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(AuthTextFieldStyle())
                
                Text("Password")
                    .font(.system(size: 15))
                
                PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)
                
                Button {
                    Task {
                        if let _ = await viewModel.signup() {
                            sessionManager.sessionState = .loggedIn
                        }
                    }
                } label: {
                    Text("Register")
                }
                .buttonStyle(PrimaryButtonStyle())
                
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
            
            if viewModel.isLoading {
                LoadingComponentView()
            }
        }
        .alert("Error", isPresented: $viewModel.presentAlert) {
            
        } message: {
            Text(viewModel.errorMessage)
        }
        
    }
}

#Preview {
    RegisterView()
        .environment(SessionManager())
}

