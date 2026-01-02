//
//  RecipeDetailView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import SwiftUI

struct RecipeDetailView: View {
    let recipe: Recipe
    
    var body: some View {
        VStack {
            Image(recipe.image)
                .resizable()
                .scaledToFill()
                .frame(height: 250)
                .clipped()
            
            VStack {
                HStack {
                    Text(recipe.name)
                        .font(.system(size: 22, weight: .semibold))
                        .aligned(.leading)
                    
                    Image(systemName: "clock.fill")
                        .font(.system(size: 15))
                    
                    Text("\(recipe.time) mins")
                        .font(.system(size: 15))
                }
                
                Text("\(recipe.instructions)")
                    .font(.system(size: 15))
            }
            .padding()
            Spacer()
            
        }
    }
}

#Preview {
    RecipeDetailView(recipe: Recipe.mockReceipes.first!)
}
