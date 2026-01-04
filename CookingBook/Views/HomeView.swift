//
//  ContentView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import SwiftUI

struct HomeView: View {
    @Environment(SessionManager.self) var sessionManger: SessionManager
    @State private var viewModel = HomeViewModel()
    
    fileprivate func RecipeRow(recipe: Recipe) -> some View {
        VStack(alignment: .leading) {
            Image(recipe.image)
                .resizable()
                .scaledToFill()
                .frame(width: itemWidth, height: itemHeight)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .clipped()
            
            Text(recipe.name)
                .lineLimit(1)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.black)
        }
    }
    
    let spacing: CGFloat = 5
    let padding: CGFloat = 5
    
    var itemWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return  (screenWidth - (spacing * 2) - (padding * 2)) / 3
    }
    
    var itemHeight: CGFloat {
        return CGFloat(1.5) * itemWidth
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(.horizontal) {
                    HStack(spacing: spacing) {
                        ForEach(0...5, id: \.self) { index in
                            NavigationLink {
                                RecipeDetailView(recipe: Recipe.mockReceipes[index])
                            } label: {
                                RecipeRow(recipe: Recipe.mockReceipes[index])
                            }
                        }
                    }
                }
                .scrollIndicators(.hidden)
                .padding(.horizontal, padding)
                Spacer()
                
                Button {
                    viewModel.showAddRecipeView = true
                } label: {
                    Text("Add Recipe")
                }
                .buttonStyle(PrimaryButtonStyle())
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.showSignOutAlert = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(.black)
                    }
                }
            }
            .alert("Are you sure you want to logout?", isPresented: $viewModel.showSignOutAlert) {
                
                Button("Sign Out", role: .destructive) {
                    if viewModel.signOut() {
                        sessionManger.sessionState = .loggedOut
                    }
                }
                
                Button("Cancel", role: .cancel) {
                    
                }
            }
        }
        .sheet(isPresented: $viewModel.showAddRecipeView) {
            AddRecipeView()
        }
    }
}

#Preview {
    HomeView()
        .environment(SessionManager())
}
