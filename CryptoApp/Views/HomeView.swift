//
//  HomeView.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 16/11/24.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var viewModel: HomeViewModel
    @State var showPortfolio: Bool = false
    @State var showEditPortfolio: Bool = false
    @State var showCoinDetail: Bool = false

    var body: some View {
        ZStack {
            Color.appColorTheme.background
                .ignoresSafeArea()
            VStack(spacing: 20) {
                navigationView
                homeStatsView
                cryptoListContainerView
            }
        }
        .sheet(isPresented: $showEditPortfolio, content: {
            presentEditPortfolioView()
        })
        .navigationDestination(isPresented: $showCoinDetail) {
            if let selectedCoin = viewModel.selectedCoin {
                CryptoDetailsView(viewModel: CryptoDetailsViewModel(coin: selectedCoin))
            }
        }
    }
}

extension HomeView {
    
    private var navigationView: some View {
        HStack {
            infoButton
            Spacer()
            
            Text(showPortfolio ? "Portfolio" : "Live Prices")
                .font(.subheadline)
                .bold()
            
            Spacer()
            forwardButton
        }
        .padding(.horizontal, 12)
        .foregroundStyle(Color.appColorTheme.accent)
    }
    
    private var infoButton: some View {
        CircularButton(systemName: showPortfolio ? "plus" : "info") {
            showEditPortfolio.toggle()
        }
        .background(
            CircularAnimationView(isAnimating: $showPortfolio)
        )
    }
    
    private var forwardButton: some View {
        CircularButton(systemName: showPortfolio ? "chevron.backward" : "chevron.forward") {
                viewModel.resetSearchBar()
            withAnimation(.easeInOut(duration: 1.0)) {
                showPortfolio.toggle()
            }
        }
    }
    
    private var homeStatsView: some View {
        HStack {
            ForEach(viewModel.arrGlobalMarketData) { stat in
                MarketStatRowView(stat: stat)
                    .frame(width: UIScreen.main.bounds.width/3)
                
            }
        }
        .frame(maxWidth: UIScreen.main.bounds.width, alignment: showPortfolio ? .trailing : .leading)
    }
    
    private var cryptoListContainerView: some View {
        VStack() {
            SearchBarView(txtSearch: $viewModel.txtSearch)
            cryptoFilterView
            if viewModel.isSearching {
                ProgressView()
            } else {
                cryptoListView
            }
            Spacer()
        }
    }
    
    private var cryptoFilterView: some View {
        HStack(spacing: 8) {
            HStack(spacing: 4) {
                Text("Coin")
                Image(systemName: viewModel.sortOption == .rankReversed ? "chevron.down" : "chevron.up")
                    .opacity(viewModel.sortOption == .rank || viewModel.sortOption == .rankReversed ? 1 : 0)
            }
            .onTapGesture {
                withAnimation(.default) {
                    viewModel.updateSortValue(sortBy: viewModel.sortOption == .rank ? .rankReversed : .rank )
                }
            }
            
            if showPortfolio {
                Spacer()
                HStack(spacing: 4) {
                    Text("Holdings")
                    
                    Image(systemName: viewModel.sortOption == .holdingseReversed ?  "chevron.down" : "chevron.up")
                        .opacity(viewModel.sortOption == .holdings || viewModel.sortOption == .holdingseReversed ? 1 : 0)

                }
                .onTapGesture {
                    withAnimation(.default) {
                        viewModel.updateSortValue(sortBy: viewModel.sortOption == .holdings ? .holdingseReversed : .holdings )
                    }
                }
            }
            Spacer()
            HStack(spacing: 4) {
                Text("Price")
                
                Image(systemName: viewModel.sortOption == .priceReversed ? "chevron.down" : "chevron.up")
                    .opacity(viewModel.sortOption == .price || viewModel.sortOption == .priceReversed ? 1 : 0)
            }
            .onTapGesture {
                withAnimation(.default) {
                    viewModel.updateSortValue(sortBy: viewModel.sortOption == .price ? .priceReversed : .price )
                }
            }
            Image(systemName: "arrow.clockwise")
                .onTapGesture {
                    self.viewModel.reloadData()
                }
        }
        .font(.caption)
        .foregroundStyle(Color.appColorTheme.secondaryText)
        .padding(.horizontal)
        .padding(.top, 8)
    }
    
    private var cryptoListView: some View {
        List {
            ForEach(showPortfolio ? viewModel.arrPortfolioCoins : viewModel.arrCrypto) { coin in
                CryptoListRowView(cryptoCurrency: coin, showHoldings: showPortfolio)
                    .onTapGesture {
                        navigateToCoinDetails(coin: coin)
                    }
            }
        }
        .overlay(content: {
            emptyPortfolioView
        })
        .refreshable {
            self.viewModel.reloadData()
        }
        .listStyle(.inset)
    }
    
    private var emptyPortfolioView: some View {
        ZStack {
            if showPortfolio && viewModel.arrPortfolioCoins.isEmpty {
                Text("You haven't added any coin to your portfolio yet.")
                    .font(.title3)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color.appColorTheme.secondaryText)
                    .padding(40)
            }
        }
        .animation(nil, value: UUID())
    }
    
    private func navigateToCoinDetails(coin: CoinModel) {
        viewModel.selectedCoin = coin
        showCoinDetail.toggle()
    }
    
    private func presentEditPortfolioView() -> some View {
        let vm = EditPortfolioViewModel(arrCoins: viewModel.arrAllCrypto, arrPortfolioCoins: viewModel.arrPortfolioCoins)
        let editPortFolioView = EditPortfolioView(viewModel: vm, arrPortfolioCoins: $viewModel.arrPortfolioCoins)
        vm.portfolioCoinsPublisher.subscribe(on: DispatchQueue.global(qos: .background))
            .sink { (coin, amount) in
                self.viewModel.updateCoin(coin: coin, amount: amount)
            }
            .store(in: &viewModel.cancellables)
        return editPortFolioView
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel())
}
