//
//  View+Extensions.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/01.
//

import Foundation
import SwiftUI


extension View {
    public func aligned(_ alignment: Alignment) -> some View {
        frame(maxWidth: .infinity, alignment: alignment)
    }
}
