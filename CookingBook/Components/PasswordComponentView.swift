//
//  PasswordComponentView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI

struct PasswordComponentView: View {
    @Binding var showPassword: Bool
    @Binding var password: String
    
    var body: some View {
        if showPassword {
            TextField("Enter you password", text: $password)
                .font(.system(size: 14))
                .textFieldStyle(AuthTextFieldStyle())
                .overlay(alignment: .trailing) {
                    Button {
                        showPassword = false
                    } label: {
                        Image(systemName: "eye")
                            .foregroundStyle(.black)
                    }
                    .padding(.bottom, 15)
                }
        } else {
            VStack {
                SecureField("Enter you password", text: $password)
                    .font(.system(size: 14))
                    .textInputAutocapitalization(.never)
                Rectangle()
                    .fill(.border)
                    .frame(height: 1)
                    .padding(.bottom, 15)
            }
            .overlay(alignment: .trailing) {
                Button {
                    showPassword = true
                } label: {
                    Image(systemName: "eye.slash" )
                        .foregroundStyle(.black)
                }
                .padding(.bottom, 15)
            }
        }
    }
}

#Preview {
    PasswordComponentView(showPassword: .constant(true), password: .constant(""))
}
