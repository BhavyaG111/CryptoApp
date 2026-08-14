//
//  CryptoListRowView.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 17/11/24.
//

import SwiftUI

struct CryptoListRowView: View {
    
    var cryptoCurrency: CoinModel
    let showHoldings: Bool
    
    var body: some View {
        HStack(alignment: .center) {
            leftColumn
            Spacer()
            if showHoldings {
                centerColumn
                Spacer()
            }
            rightColumn
        }
        .font(.subheadline)
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}

#Preview {
    //    let coin = CoinModel(id: "bitcoin", symbol: "btc", name: "Bitcoin", image: "https://coin-images.coingecko.com/coins/images/1/large/bitcoin.png?1696501400", currentPrice: 961088, marketCap: 191017108121687, marketCapRank: 1, fullyDilutedValuation: 1, totalVolume: 10, high24H: 10, low24H: 10, priceChange24H: 10, priceChangePercentage24H: 10, marketCapChange24H: 10, marketCapChangePercentage24H: 10, circulatingSupply: 10, totalSupply: 10, maxSupply: 10, ath: 10, athChangePercentage: 10, athDate: "10", atl: 10, atlChangePercentage: 10, atlDate: "10", roi: Roi(times: 2, currency: .btc, percentage: 2), lastUpdated: "", sparklineIn7D: SparklineIn7D(price: []), priceChangePercentage24HInCurrency: 10, currentHolding: 10)
    Group {
        
        CryptoListRowView(cryptoCurrency: DeveloperPreview.instance.coin, showHoldings: true)
        
        CryptoListRowView(cryptoCurrency: DeveloperPreview.instance.coin2, showHoldings: true)
        
        CryptoListRowView(cryptoCurrency: DeveloperPreview.instance.coin, showHoldings: false)
        
    }
}

extension CryptoListRowView {
    
    private var leftColumn: some View {
        HStack {
            Text("\(cryptoCurrency.marketCapRank)")
                .font(.caption)
                .foregroundStyle(Color.appColorTheme.secondaryText)
            
            CoinImageView(coin: cryptoCurrency)
                .frame(width: 40, height: 40, alignment: .center)
            
            Text(cryptoCurrency.symbol.uppercased())
                .font(.headline)
                .foregroundStyle(Color.appColorTheme.accent)
        }
    }
    
    private var centerColumn: some View {
        VStack(alignment: .trailing) {
            Text("\((cryptoCurrency.currentHoldingValue ?? 0).localeCurrency)")
            
            Text("\((cryptoCurrency.currentHolding ?? 0).numberAsString)")
        }
        .foregroundStyle(Color.appColorTheme.accent)
    }
    
    private var rightColumn: some View {
        VStack(alignment: .trailing) {
            Text("\(cryptoCurrency.currentPrice.localeCurrency)")
                .foregroundStyle(Color.appColorTheme.accent)
            
            let isPositivePer = cryptoCurrency.priceChangePercentage24H >= 0
            Text("\(cryptoCurrency.priceChangePercentage24H.numberAsString)%")
                .foregroundStyle( isPositivePer ? Color.appColorTheme.green :   Color.appColorTheme.red)
        }
    }
}
