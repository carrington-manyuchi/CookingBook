//
//  AddRecipeViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import Foundation
import SwiftUI
import FirebaseStorage
import FirebaseAuth
import FirebaseFirestore


@Observable
class AddRecipeViewModel {
    var recipeName: String = ""
    var preparationTime = 0
    var instructions: String = ""
    var showImageOptions: Bool = false
    var showLibrary = false
    var displayedRecipeImage: Image?
    var recipeImage: UIImage?
    var showCamera = false
    var uploadProgress: Float = 0
    var isupLoading: Bool = false
    
    
    func addRecipe() async {
        guard recipeName.count >= 2 else {
            return
        }
        
        
        
    }
    
    
    func upload() async -> URL? {
        guard let userId = Auth.auth().currentUser?.uid else {
            return nil
        }
        guard let recipeImage = recipeImage,
        let imageData = recipeImage.jpegData(compressionQuality: 0.7) else {
            return nil
        }
        
        
        
        let imageID = UUID().uuidString.lowercased().replacingOccurrences(of: "-", with: "_")
        let imageName = "\(imageID).jpg"
        let imagePath = "images/\(userId)/\(imageName)"
        let storageRef = Storage.storage().reference(withPath: imagePath)
        
        let metadata = StorageMetadata()
        metadata.contentType = "image/jpg"
        isupLoading = true
        
        do {
            let _ = try await storageRef.putDataAsync(imageData, metadata: metadata) { progress in
                if let progress = progress {
                    let percentComplete = Float(progress.completedUnitCount / progress.totalUnitCount)
                    self.uploadProgress = percentComplete
                    
                }
            }
            isupLoading = false
            let downloadURL = try await storageRef.downloadURL()
            return downloadURL
        } catch {
            isupLoading = false
            return nil
        }
    }
}
