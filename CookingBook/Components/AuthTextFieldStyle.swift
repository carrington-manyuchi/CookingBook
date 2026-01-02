//
//  AuthTextFieldStyle.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI


struct AuthTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        VStack {
            configuration
                .font(.system(size: 14))
                .textInputAutocapitalization(.never)
            
            Rectangle()
                .foregroundColor(.border)
                .frame(height: 1)
                .padding(.bottom, 15)
        }
    }
}
