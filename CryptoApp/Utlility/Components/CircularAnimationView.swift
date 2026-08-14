//
//  CircularAnimationView.swift
//  CryptoApp
//
//  Created by Bhavya on 01/12/24.
//

import SwiftUI

struct CircularAnimationView: View {
    
    @Binding var isAnimating: Bool
    @State var opacity: CGFloat = 1.0

    var body: some View {
        Circle()
            .stroke(lineWidth: 5)
            .scale(isAnimating ? 1 : 0)
            .opacity(isAnimating ? 0 : 1)
            .animation(isAnimating ? Animation.easeInOut(duration: 2.0) : .none, value: UUID())
            .frame(width: 80, height: 80)
//            .onAppear(perform: {
//                isAnimating.toggle()
//            })
    }
}

#Preview {
    CircularAnimationView(isAnimating: .constant(true))
        .foregroundStyle(Color.yellow)
        .frame(width: 100, height: 100)
}
