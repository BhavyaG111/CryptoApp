//
//  LaunchScreenView.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 16/11/24.
//

import SwiftUI

struct LaunchScreenView: View {
    
    @State var shouldNavigate: Bool = false
    let text = "Loading your portfolio..."
    @State private var enabled = false
    
    var body: some View {
        ZStack {
            if shouldNavigate {
                NavigationStack{
                    HomeView(viewModel: HomeViewModel())
                }
                .navigationBarHidden(true)
            } else {
                VStack {
                    Image(.logoTransparent)
                        .frame(width: 120, height: 120, alignment: .center)
                        .aspectRatio(contentMode: .fit)
                    withAnimation {
                        HStack(spacing: 0) {
                            ForEach(Array(text.enumerated()), id: \.0) { (n, ch) in
                                Text(String(ch))
                                    .font(.callout)
                                    .bold()
                                    .foregroundStyle(Color.launchTheme.accent)
                                    .offset(y: enabled ? 3 : 0.0)
                                    .animation(Animation.default.delay(Double(n)/20), value: enabled)
                            }
                        }
                    }
                }
                .onAppear(perform: {
                    self.enabled.toggle()
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0, execute: {
                        self.shouldNavigate = true
                    })
                })
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color.launchBackground
                .ignoresSafeArea()
        )
    }
}

#Preview {
    LaunchScreenView()
}
