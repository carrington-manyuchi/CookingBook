//
//  AddRecipeView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI
import PhotosUI

struct AddRecipeView: View {
    @State private var viewModel = AddRecipeViewModel()
    @StateObject var imageLoaderViewModel = ImageLoaderViewModel()
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading) {
                Text("What's new")
                    .font(.system(size: 26, weight: .bold))
                
                ZStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(.primaryFormEntry)
                            .frame(height: 200)
                        Image(systemName: "photo.fill")
                    }
                    if let  displayedRecipeImage = viewModel.displayedRecipeImage {
                        displayedRecipeImage
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                            .clipped()
                    }
                }
                .onTapGesture {
                    viewModel.showImageOptions = true
                }
                
                Text("Recipe Name")
                    .font(.system(size: 15, weight: .semibold))
                    .padding(.top, 20)
                
                TextField("", text: $viewModel.recipeName)
                    .textFieldStyle(CapsuleTextFieldStyle())
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                
                Text("Preparation Time")
                    .font(.system(size: 15, weight: .semibold))
                    .padding(.top)
                
                
                Picker(selection: $viewModel.preparationTime) {
                    ForEach(0...120, id: \.self) { time in
                        if time % 5 == 0 {
                            Text("\(time) minutes")
                                .tag(time)
                                .font(.system(size: 15))
                        }
                    }
                } label: {
                    Text("Prep Time")
                }
                
                Text("Cooking Instructions")
                    .font(.system(size: 15, weight: .semibold))
                    .padding(.top)
                
                TextEditor(text: $viewModel.instructions)
                    .frame(height: 150)
                    .background(.primaryFormEntry)
                    .scrollContentBackground(.hidden)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                Button {
                    Task {
                        await viewModel.addRecipe()
                    }
                } label: {
                    Text("Add recipe")
                }
                .buttonStyle(PrimaryButtonStyle())
                Spacer()
            }
            .padding(.horizontal)
            .photosPicker(isPresented: $viewModel.showLibrary, selection: $imageLoaderViewModel.imageSelection, matching: .images, photoLibrary: .shared())
            .onChange(of: imageLoaderViewModel.imageToUpload, { oldValue, newValue in
                if let newValue = newValue {
                    viewModel.displayedRecipeImage = Image(uiImage: newValue)
                    viewModel.recipeImage = newValue
                }
            })
            .confirmationDialog("Upload an image to your recipe", isPresented: $viewModel.showImageOptions, titleVisibility: .visible) {
                Button {
                    viewModel.showLibrary = true
                } label: {
                    Text("Upload from library")
                }
                
                Button {
                    viewModel.showCamera = true
                } label: {
                    Text("Upload from camera")
                }
            }
            .fullScreenCover(isPresented: $viewModel.showCamera) {
                CameraPicker { image in
                    viewModel.displayedRecipeImage =  Image(uiImage: image)
                    viewModel.recipeImage = image
                }
            }
            if viewModel.isupLoading {
                ProgressComponentView(value: $viewModel.uploadProgress)
            }
        }
    }
}

#Preview {
    AddRecipeView()
}
