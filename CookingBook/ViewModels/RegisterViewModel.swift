//
//  RegisterViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore

@Observable
class RegisterViewModel {
    var username: String = ""
    var email: String = ""
    var password: String = ""
    var showPassword = false
    var isLoading: Bool = false
    var errorMessage: String = ""
    var presentAlert = false
    
    func signup() async -> User?  {
        isLoading = true
        errorMessage = ""
        
        guard username.count > 3 && username.count < 20 else {
            errorMessage = "Username must be between 3 and 20 characters"
            isLoading = false
            return nil
        }
        
        guard !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Please enter an email"
            isLoading = false
            return nil
        }
        
        guard !password.isEmpty else {
            errorMessage = "Please enter a password"
            isLoading = false
            return nil
        }
        
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let userId = result.user.uid
            let user = User(id: userId, username: username, email: email)
            
            try Firestore.firestore().collection("users").document(userId).setData(from: user
            )
            isLoading = false
            return user
            
        } catch let error as NSError {
            errorMessage = "Sign Up Failed"
            
            if let authErrorCode = AuthErrorCode(rawValue: error.code) {
                switch authErrorCode {
                case .emailAlreadyInUse:
                    errorMessage = "Email already in use"
                case .invalidEmail:
                    errorMessage = "Invalid email address"
                case .weakPassword:
                    errorMessage = "Password is too weak"
                case .networkError:
                    errorMessage = "Network error. Please check your connection"
                case .tooManyRequests:
                    errorMessage = "Too many attempts. Please try again later"
                default:
                    break
                }
            }
            isLoading = false
            presentAlert = true
            return nil
        }
    }
}

