//
//  AddRecipeView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI

struct AddRecipeView: View {
    @State private var viewModel = AddRecipeViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("What's new")
                .font(.system(size: 26, weight: .bold))
            
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(.primaryFormEntry)
                    .frame(height: 200)
                Image(systemName: "photo.fill")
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
                
            } label: {
                Text("Add recipe")
            }
            .buttonStyle(PrimaryButtonStyle())
            Spacer()
        }
        .padding(.horizontal)
    }
}

#Preview {
    AddRecipeView()
}
