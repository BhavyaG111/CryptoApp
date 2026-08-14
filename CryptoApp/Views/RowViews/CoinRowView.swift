//
//  CoinRowView.swift
//  CryptoApp
//
//  Created by Bhavya on 05/12/24.
//

import SwiftUI

struct CoinRowView: View {
    
    var coin: CoinModel
    
    var body: some View {
        VStack {
            CoinImageView(coin: coin)
                .frame(width: 50)
            Spacer()
            
            Text(coin.symbol.uppercased())
                .foregroundStyle(Color.appColorTheme.accent)
                .font(.headline)
                .lineLimit(1)
            
            Text(coin.name)
                .foregroundStyle(Color.appColorTheme.secondaryText)
                .font(.caption)
                .lineLimit(2)

            Spacer()
            
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
    }
}

#Preview {
    Group {
        CoinRowView(coin: DeveloperPreview.instance.coin)
        CoinRowView(coin: DeveloperPreview.instance.coin2)

    }
    .previewLayout(.sizeThatFits)
}
