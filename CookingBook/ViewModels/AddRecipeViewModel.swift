//
//  AddRecipeViewModel.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/02.
//

import Foundation
import SwiftUI

@Observable
class AddRecipeViewModel {
   var recipeName: String = ""
   var preparationTime = 0
   var instructions: String = ""
}
