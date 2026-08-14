//
//  CryptoDetailsViewModel.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 16/11/24.
//

import Foundation
import SwiftUI
import Combine

class CryptoDetailsViewModel: ObservableObject {
    
    @Published private(set) var coin: CoinModel
    @Published private(set) var coinDetails: CoinDetailsModel?
    @Published var isSearching: Bool = false
    @Published private(set) var arrOverView: [MarketStatsModel] = []
    @Published private(set) var arrAdditionalData: [MarketStatsModel] = []
    private var cancellables: Set<AnyCancellable> = Set<AnyCancellable>()
    
    init(coin: CoinModel) {
        self.coin = coin
        apiGetCoinDetails()
        addSubscriber()
    }
    
    func handleCoinDetailResult(model: CoinDetailsModel) {
        self.coinDetails = model
    }
    
    func addSubscriber() {
        $coinDetails
            .combineLatest($coin)
            .map(mapCoinDetailsToStats)
            .sink(receiveValue: { [weak self] returnedModels in
                self?.arrOverView = returnedModels.overView
                self?.arrAdditionalData = returnedModels.additional
            })
            .store(in: &cancellables)
    }
    
    func mapCoinDetailsToStats(details: CoinDetailsModel?, coinModel: CoinModel) -> (overView: [MarketStatsModel], additional: [MarketStatsModel]) {
        let arrayOverView = mapOverViewStats(coinModel: coinModel)
        let arrayAdditional = mapAdditionalStats(details: details, coinModel: coinModel)
        return (overView: arrayOverView, additional: arrayAdditional)
    }
    
    func mapOverViewStats(coinModel: CoinModel) -> [MarketStatsModel] {
        let price = coinModel.currentPrice.localeCurrency
        let priceChange = coinModel.priceChangePercentage24H
        let priceStat = MarketStatsModel(title: "Current Price", value: price, percentageChange: priceChange)
        
        let marketCap = Double(coinModel.marketCap).formattedWithAbbreviations()
        let marketCapChange = coinModel.marketCapChangePercentage24H
        let marketCapStat = MarketStatsModel(title: "Market Capitalization", value: marketCap, percentageChange: marketCapChange)
        
        let rank = "\(coinModel.marketCapRank)"
        let rankStat = MarketStatsModel(title: "Rank", value: rank, percentageChange: nil)
        
        let volume = coinModel.totalVolume.formattedWithAbbreviations()
        let volumeStat = MarketStatsModel(title: "Volume", value: volume, percentageChange: nil)
        
        return [priceStat, marketCapStat, rankStat, volumeStat]
    }
    
    func mapAdditionalStats(details: CoinDetailsModel?, coinModel: CoinModel) -> [MarketStatsModel] {
        let high24H = coinModel.high24H.localeCurrency
        let high24HStat = MarketStatsModel(title: "24h", value: high24H, percentageChange: nil)
        
        let low24H = coinModel.low24H.localeCurrency
        let low24HStat = MarketStatsModel(title: "24h Low", value: low24H, percentageChange: nil)
        
        let priceChange24h = coinModel.priceChange24H.localeCurrency
        let pricePercentageChange24h = coinModel.priceChangePercentage24H
        let priceChange24hStat = MarketStatsModel(title: "24h Price Change", value: priceChange24h, percentageChange: pricePercentageChange24h)
        
        let marketCap24h = Double(coinModel.marketCapChange24H).formattedWithAbbreviations()
        let marketCapChange24h = coinModel.marketCapChangePercentage24H
        let marketCap24hStat = MarketStatsModel(title: "24h Market Cap Change", value: marketCap24h, percentageChange: marketCapChange24h)
        
        let blockTime = details?.blockTimeInMinutes ?? 0
        let blockTimeStr = blockTime == 0 ? "N/A" : " \(blockTime)"
        let blockTimeStat = MarketStatsModel(title: "Block Time", value: blockTimeStr, percentageChange: nil)
     
        let hashingAlgorithm = details?.hashingAlgorithm
        let hashingAlgorithmStat = MarketStatsModel(title: "Hashing Algorithm", value: hashingAlgorithm, percentageChange: nil)
        
        return [high24HStat, low24HStat, priceChange24hStat, marketCap24hStat, blockTimeStat, hashingAlgorithmStat]
    }
    
    func apiGetCoinDetails() {
        isSearching = true
        RestManager.makeRequest(endPoint: .coinDetail(coinId: coin.id), ofType: CoinDetailsModel.self) { [weak self] result in
            self?.isSearching = false
            switch result {
            case .success(let model):
                self?.handleCoinDetailResult(model: model)
            case .failure(let error):
                print("Error in coinList " , error.localizedDescription)
            }
        }
    }
}
