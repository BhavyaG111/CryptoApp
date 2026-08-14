//
//  HomeViewModel.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 16/11/24.
//

import Foundation
import SwiftUI
import Combine

class HomeViewModel: ObservableObject {
    
    enum SortOption {
        case rank
        case rankReversed
        case price
        case priceReversed
        case holdings
        case holdingseReversed
    }
    
    @Published private(set) var arrGlobalMarketData: [MarketStatsModel] = []
    @Published private(set) var arrCrypto: [CoinModel] = []
    @Published var arrPortfolioCoins: [CoinModel] = []
    @Published var txtSearch: String = ""
    @Published private(set) var isSearching: Bool = true
    @Published private(set) var sortOption: SortOption = .rank
    private(set) var arrAllCrypto: [CoinModel] = []
    var cancellables: Set<AnyCancellable> = Set<AnyCancellable>()
    private let portfolioDataService: PortfolioDataService = PortfolioDataService()
    var resultant: [String] = []
    @Published var selectedCoin: CoinModel? = nil

    init() {
        resetSearchBar()
        apiGetCoinsList()
        apiGetGlobalData()
        addSearchBarSubscriber()
        addPortfolioDataSubscriber()
        let foo = 0x10
        print(foo)

    }
    
    func resetSearchBar() {
        txtSearch = ""
    }
    
    func updateCoin(coin: CoinModel, amount: Double) {
        portfolioDataService.updatePortfolio(coin: coin, amount: amount)
    }
    
    func updateSortValue(sortBy: SortOption) {
        self.sortOption = sortBy
    }
    
    func reloadData() {
        apiGetCoinsList()
        apiGetGlobalData()
        HapticManager.notification(type: .success)
    }
    
    private func addSearchBarSubscriber() {
        $txtSearch
            .combineLatest($sortOption)
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
            .map(mapSortFilterCoins)
            .sink { [weak self] coinModel in
                self?.arrCrypto = coinModel
            }
            .store(in: &cancellables)
    }
    
    private func addPortfolioDataSubscriber() {
        $arrCrypto
            .combineLatest(portfolioDataService.$arrPortfolioEntity)
            .map(mapCoinsToPortfolioCoins)
            .sink { [weak self] coins in
                self?.arrPortfolioCoins = self?.sortedCoinsByHoldingsIfNeeded(coins: coins) ?? []
                self?.addPortfolioToGlobalMarketData()
            }.store(in: &cancellables)
    }
    
    private func mapCoinsToPortfolioCoins(coinModels: [CoinModel], portfolioEntity: [PortfolioEntity]) -> [CoinModel] {
        coinModels
            .compactMap { coin -> CoinModel? in
                guard let entity = portfolioEntity.first(where: { $0.coinId == coin.id }) else { return nil }
                var coinObj = coin
                coinObj.updateHoldings(amount: entity.amount)
                return coinObj
            }
    }
    
    private func mapSortFilterCoins(searchText: String, sortOption: SortOption) -> [CoinModel] {
        if searchText.isEmpty {
            var arrCoins = self.arrAllCrypto
            sortedCoins(sortBy: sortOption, coins: &arrCoins)
            return arrCoins
        } else {
            var arrCoins = filterCoins(searchText: searchText)
            sortedCoins(sortBy: sortOption, coins: &arrCoins)
            return arrCoins
        }
    }
    
    private func filterCoins(searchText: String) -> [CoinModel] {
        let arrFilteredCoins = (self.arrAllCrypto).filter({ coin in
            return coin.symbol.lowercased().contains(searchText.lowercased()) ||
            coin.name.lowercased().contains(searchText.lowercased())
        })
        return arrFilteredCoins
    }
    
    private func sortedCoins(sortBy: SortOption, coins: inout [CoinModel]) {
        switch sortBy {
        case .rank, .holdings:
            coins.sort(by: {$0.marketCapRank < $1.marketCapRank})
        case .rankReversed, .holdingseReversed:
            coins.sort(by: {$0.marketCapRank > $1.marketCapRank})
        case .price:
            coins.sort(by: {$0.currentPrice < $1.currentPrice})
        case .priceReversed:
            coins.sort(by: {$0.currentPrice > $1.currentPrice})
        }
    }
    
    private func sortedCoinsByHoldingsIfNeeded(coins: [CoinModel]) -> [CoinModel] {
        switch sortOption {
        case .holdings:
            return coins.sorted(by: {($0.currentHoldingValue ?? 0) < ($1.currentHoldingValue ?? 0)})
        case .holdingseReversed:
            return coins.sorted(by: {($0.currentHoldingValue ?? 0) > ($1.currentHoldingValue ?? 0)})
        default:
            return coins
        }
    }
    
    private func handleMarketData(model: GlobalModel) {
        let marketCap = MarketStatsModel(title: "Market Cap", value: model.data.marketCap, percentageChange: model.data.marketCapChangePercentage24HUsd)
        let volume = MarketStatsModel(title: "24h Volume", value: model.data.volume, percentageChange: nil)
        let btcDominance = MarketStatsModel(title: "BTC Dominance", value: model.data.btcDominance, percentageChange: nil)
        self.arrGlobalMarketData = [marketCap, volume, btcDominance]
        addPortfolioToGlobalMarketData()
    }
    
    private func addPortfolioToGlobalMarketData() {
        if let index = arrGlobalMarketData.firstIndex(where: {$0.title == "Portfolio Value" }) {
            arrGlobalMarketData[index] = updatePortfolioPercentageChange()
        } else {
            arrGlobalMarketData.append(updatePortfolioPercentageChange())
        }
    }
    
    private func updatePortfolioPercentageChange() ->  MarketStatsModel {
        let portfolioValue = arrPortfolioCoins.map { return $0.currentHoldingValue ?? 0 }.reduce(0.0, +)
        let previousValue = arrPortfolioCoins.map { coin -> Double in
            let currentHoldings = coin.currentHoldingValue ?? 0
            let precentageChange = coin.priceChangePercentage24H / 100
            let previousChange = currentHoldings / (1 + precentageChange)
            return previousChange
        } .reduce(0.0, +)
        let portfolioPerChange = ((portfolioValue - previousValue) / previousValue) * 100
        return MarketStatsModel(title: "Portfolio Value", value: portfolioValue.localeCurrency, percentageChange: portfolioPerChange)
    }
    
    private func handleCoinList(model: [CoinModel]) {
        LocalFileManager.instance.saveJSON(model, folderName: "jsonFiles", fileName: "coinList")
       arrAllCrypto = model
       arrCrypto = model
    }
    
    private func handleGlobalMarketData(model: GlobalModel) {
        LocalFileManager.instance.saveJSON(model, folderName: "jsonFiles", fileName: "global")
        handleMarketData(model: model)
    }
}

// MARK: - API Calls
extension HomeViewModel {
    
    private func apiGetCoinsList() {
        isSearching = true
        if let storedCoinModel = LocalFileManager.instance.retrieve(folderName: "jsonFiles", fileName: "coinList", as: [CoinModel].self) {
            isSearching = false
            handleCoinList(model: storedCoinModel)
        } else {
            RestManager.makeRequest(endPoint: .coinList, ofType: [CoinModel].self) { [weak self] result in
                self?.isSearching = false
                switch result {
                case .success(let model):
                    self?.handleCoinList(model: model)
                case .failure(let error):
                    print("Error in coinList " , error.localizedDescription)
                }
            }
        }
    }
    
    private func apiGetGlobalData() {
        if let storedGlobalData = LocalFileManager.instance.retrieve(folderName: "jsonFiles", fileName: "global", as: GlobalModel.self) {
            handleGlobalMarketData(model: storedGlobalData)
        } else {
            RestManager.makeRequest(endPoint: .global, ofType: GlobalModel.self) { [weak self] result in
                switch result {
                case .success(let model):
                    self?.handleGlobalMarketData(model: model)
                case .failure(let error):
                    print("Error in arrGlobalMarketData " , error.localizedDescription)
                }
            }
        }
    }
}
