//
//  CircularButton.swift
//  CryptoApp
//
//  Created by Bhavya on 01/12/24.
//

import SwiftUI

struct CircularButton: View {
    
    private(set) var systemName: String = ""
    private(set) var shadowColor: Color = Color.appColorTheme.accent.opacity(0.5)
    private(set) var padding: CGFloat = 0
    private(set) var backgroundColor: Color = Color.appColorTheme.background
    var action: (() -> (Void))?
    
//    init(systemName: String?, shadowColor: Color?, padding: CGFloat?, backgroundColor: Color?) {
//        if let systemName = systemName {
//            self.systemName = systemName
//        }
//        if let shadowColor = shadowColor {
//            self.shadowColor = shadowColor
//        }
//        if let padding = padding {
//            self.padding = padding
//        }
//        if let backgroundColor = backgroundColor {
//            self.backgroundColor = backgroundColor
//        }
//    }
    
    var body: some View {
        Button {
            action?()
        } label: {
            Image(systemName: systemName)
        }
        .frame(width: 48, height: 48)
        .font(.headline)
//        .padding(.all, padding)
        .background(backgroundColor)
        .clipShape(Circle())
        .shadow(color: shadowColor, radius: 6, x: 0, y: 0)
    }
}

#Preview {
    CircularButton(systemName: "info")
}
