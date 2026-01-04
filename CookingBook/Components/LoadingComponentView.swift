//
//  LoadingComponentView.swift
//  CookingBook
//
//  Created by Manyuchi, Carrington C on 2026/01/03.
//

import SwiftUI

struct LoadingComponentView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
            ProgressView()
                .tint(.white)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    LoadingComponentView()
}
