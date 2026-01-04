//
//  LoginViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore

@Observable
class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var showPassword: Bool = false
    var presentRegisterView: Bool = false
    var errorMessage = ""
    var presentAlert: Bool = false
    var isLoading: Bool = false
    
    func login() async -> User? {
        isLoading = true
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            let user = try await Firestore.firestore().collection("users").document(result.user.uid).getDocument(as: User.self)
            isLoading = false
            return user
        } catch(let error as NSError) {
            isLoading = false
            errorMessage = "Login Failed"
            
            if let authErrorCode = AuthErrorCode(rawValue: error.code) {
                switch authErrorCode {
                case .wrongPassword:
                    errorMessage = "Wrong password entered"
                case .invalidEmail:
                    errorMessage = "Invalid email address"
                case .networkError:
                    errorMessage = "Network error. Please check your connection"
                default:
                    break
                }
            }
            presentAlert = true
            return nil 
        }
    }
}

 
