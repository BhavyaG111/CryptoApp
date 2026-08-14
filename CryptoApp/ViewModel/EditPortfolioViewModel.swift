//
//  EditPortfolioViewModel.swift
//  CryptoApp
//
//  Created by Bhavya on 05/12/24.
//

import Foundation
import SwiftUI
import Combine

class EditPortfolioViewModel: ObservableObject {
    
    @Published var txtSearch: String = ""
    @Published var txtAmountHolding: String = ""
    @Published private(set) var arrCoins: [CoinModel]
    @Published private(set) var selectedCoin: CoinModel?
    @Published var showCheckmark: Bool = false
    //    @Binding var arrPortfolioCoins: [CoinModel]
    private(set) var arrAllCrypto: [CoinModel] = []
    private(set) var cancellables: Set<AnyCancellable> = Set<AnyCancellable>()
    let portfolioCoinsPublisher: PassthroughSubject<(coin: CoinModel, amount: Double), Never> = PassthroughSubject()
    
    init(arrCoins: [CoinModel], arrPortfolioCoins: [CoinModel]) {
        self.arrAllCrypto = arrCoins
        self.arrCoins = arrCoins
        //self.arrPortfolioCoins = arrPortfolioCoins
        addSubscribers()
    }
    
    func updateCoinSelection(coin: CoinModel?) {
        selectedCoin = coin
    }
    
    func updateCoin(coin: CoinModel, amount: Double) {
        portfolioCoinsPublisher.send((coin: coin, amount: amount))
    }
    
    private func addSubscribers() {
        $txtSearch
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
            .map { [weak self] (searchText) -> [CoinModel] in
                if searchText.isEmpty {
                    return self?.arrAllCrypto ?? []
                } else {
                    let arrFilteredCoins = (self?.arrAllCrypto ?? []).filter({ coin in
                        return coin.symbol.lowercased().contains(searchText.lowercased()) ||
                        coin.name.lowercased().contains(searchText.lowercased())
                    })
                    return arrFilteredCoins
                }
            }.sink { [weak self] coinModel in
                self?.arrCoins = coinModel
            }
            .store(in: &cancellables)
        
        //        portfolioCoinsPublisher.subscribe(on: DispatchQueue.main)
        //            .sink { [weak self] model in
        //                self?.arrPortfolioCoins = model
        //            }
        //            .store(in: &cancellables)
        
    }
}
