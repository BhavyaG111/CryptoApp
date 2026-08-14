//
//  EditPortfolioView.swift
//  CryptoApp
//
//  Created by Bhavya on 05/12/24.
//

import SwiftUI
import Combine

struct EditPortfolioView: View {
    
    @Environment(\.dismiss) private var dismiss
    @StateObject var viewModel: EditPortfolioViewModel
    @Binding var arrPortfolioCoins: [CoinModel]

    var body: some View {
        NavigationStack {
            ZStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        searchBarView
                        coinListView
                        if viewModel.selectedCoin != nil {
                            portfolioInputView
                        }
                        Spacer()
                    }
                }
                .padding(.top)
                .navigationTitle("Edit Portfolio")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        buttonBack
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        buttonSaveCoin
                    }
                }
                .foregroundStyle(Color.appColorTheme.accent)
            }
            .onChange(of: viewModel.txtSearch, initial: false, { oldValue, newValue in
                if newValue.isEmpty {
                    removeSelectedCoin()
                }
            })
            .overlay {
                viewOverlay
            }
        }
    }
}

#Preview {
    EditPortfolioView(viewModel: EditPortfolioViewModel(arrCoins: [DeveloperPreview.instance.coin, DeveloperPreview.instance.coin2], arrPortfolioCoins: [DeveloperPreview.instance.coin]), arrPortfolioCoins: .constant([DeveloperPreview.instance.coin]))
}

extension EditPortfolioView {
    
    private var searchBarView: some View {
        SearchBarView(txtSearch: $viewModel.txtSearch)
    }
    
    private var coinListView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(viewModel.txtSearch.isEmpty ? arrPortfolioCoins : viewModel.arrCoins) { coin in
                    CoinRowView(coin: coin)
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.5)) {
                                viewModel.updateCoinSelection(coin: coin)
                            }
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(lineWidth: 1)
                                .foregroundStyle((coin.id == viewModel.selectedCoin?.id) ? Color.appColorTheme.green : .clear)
                        )
                }
            }
            .padding(.leading)
        }
    }
    
    private var portfolioInputView: some View {
        VStack(alignment: .leading, spacing: 16)  {
            selectedCoinCurrentValueView
            Divider()
            amountHoldingView
            Divider()
            currentValueView
        }
        .font(.headline)
        .foregroundStyle(Color.appColorTheme.accent)
    }
    
    private var selectedCoinCurrentValueView: some View {
        VStack {
            HStack {
                Text("Current price of \(viewModel.selectedCoin?.symbol.uppercased() ?? ""):")
                Spacer()
                Text(viewModel.selectedCoin?.currentPrice.localeCurrency ?? "")
            }
            .padding(.horizontal, 20)
        }
    }
    
    private var amountHoldingView: some View {
        VStack {
            HStack {
                Text("Amount holding:")
                Spacer()
                TextField("Ex. 4.5", text: $viewModel.txtAmountHolding)
                    .multilineTextAlignment(.trailing)
                    .keyboardType(.decimalPad)
            }
            .padding(.horizontal, 20)
        }
    }
    
    private var currentValueView: some View {
        VStack {
            HStack {
                Text("Current value:")
                Spacer()
                Text(getCurrentHoldingValue().localeCurrency)
            }
            .padding(.horizontal, 20)
        }
    }
    
    func getCurrentHoldingValue() -> Double {
        if let quantity = Double(viewModel.txtAmountHolding) {
            return quantity * (viewModel.selectedCoin?.currentPrice ?? 0)
        } else {
            return 0
        }
    }
    
    private var buttonBack: some View {
        Button(action: {
            dismiss.callAsFunction()
        }, label: {
            Image(systemName: "xmark")
        })
    }
    
    private var buttonSaveCoin: some View {
        Button(action: {
            saveCoinPressed()
        }, label: {
            Text("SAVE")
                .font(.headline)
        })
        .opacity((viewModel.selectedCoin != nil) &&
                 //                 Double(viewModel.txtAmountHolding) ?? -1 > 0 &&
                 (viewModel.selectedCoin?.currentHolding ?? 0 !=  Double(viewModel.txtAmountHolding) ?? 0) ? 1 : 0)
    }
    
    private func saveCoinPressed() {
        guard let selectedCoin = viewModel.selectedCoin else { return }
        viewModel.updateCoin(coin: selectedCoin, amount: Double(viewModel.txtAmountHolding) ?? 0)
        withAnimation(.easeIn) {
            viewModel.showCheckmark = true
            removeSelectedCoin()
        }
        self.endEditing()
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
            withAnimation(.easeOut) {
                viewModel.showCheckmark = false
            }
        })
    }
    
    private func removeSelectedCoin() {
        viewModel.updateCoinSelection(coin: nil)
        viewModel.txtAmountHolding = ""
        viewModel.txtSearch = ""
    }
    
    private var viewOverlay: some View {
        Image(systemName: "checkmark.circle")
            .font(.largeTitle)
            .scaleEffect(2.0)
            .foregroundStyle(Color.appColorTheme.green)
            .padding(40)
            .frame(width: 140, height: 140)
            .background(.thickMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .opacity(viewModel.showCheckmark ? 1 : 0)
    }
}
