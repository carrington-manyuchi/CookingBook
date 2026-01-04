//
//  AddRecipeViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI
import FirebaseStorage
import FirebaseAuth


@Observable
class AddRecipeViewModel {
    var recipeName: String = ""
    var recipeImage: UIImage?
    var preparationTime = 0
    var instructions: String = ""
    var showImageOptions: Bool = false
    var showLibrary = false
    var displayedRecipeImage: Image?
    var showCamera = false
    var uploadProgress: Float = 0
    
    
    func upload() async  {
        guard let userId = Auth.auth().currentUser?.uid else {
            return
        }
        guard let recipeImage = recipeImage,
        let imageData = recipeImage.jpegData(compressionQuality: 0.7) else {
            return
        }
        
        
        
        let imageID = UUID().uuidString.lowercased().replacingOccurrences(of: "-", with: "_")
        let imageName = "\(imageID).jpg"
        let imagePath = "images/\(userId)/\(imageName)"
        let storageRef = Storage.storage().reference(withPath: imagePath)
        let metadata = StorageMetadata()
        metadata.contentType = "image/jpg"
        
        do {
            let _ = try await storageRef.putData(imageData, metadata: metadata) { progress in
                if let progress = progress {
                    let percentComplete = Float(progress.completedUnitCount / progress.totalUnitCount)
                    self.uploadProgress = percentComplete
                    
                }
            }
        } catch {
            
        }
    }
}
