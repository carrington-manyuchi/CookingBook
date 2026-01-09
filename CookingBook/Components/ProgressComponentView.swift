//
//  ProgressComponentView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/04.
//

import SwiftUI

struct ProgressComponentView: View {
    @Binding var value: Float
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
            ProgressView("Uploading...", value: value, total: 10)
            .padding(.horizontal)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ProgressComponentView(value: .constant(0.5))
}
