//
//  CryptoDetailsView.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 16/11/24.
//

import SwiftUI

struct CryptoDetailsView: View {
    
    @ObservedObject var viewModel: CryptoDetailsViewModel
    @State var isExpanded: Bool = false
    private let spacing: CGFloat = 16
    private let gridColumns: [GridItem] = [GridItem(.flexible()), GridItem(.flexible())]
    
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                labelHeading
                    .padding(.horizontal, 16)
                if viewModel.isSearching {
                    ProgressView()
                }
                viewGraph
                Group {
                    viewOverView
                    Divider()
                    viewAdditionalDetails
                    Divider()
                    viewHyperLinks
                }
                .padding(.horizontal, 16)
                Spacer()
              
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        
                    }, label: {
                        HStack {
                            Text(viewModel.coin.symbol.uppercased())
                            
                            CoinImageView(coin: viewModel.coin)
                                .frame(width: 24, height: 24, alignment: .center)
                        }
                    })
                    
                }
            }
            .foregroundStyle(Color.appColorTheme.accent)
            .toolbarTitleDisplayMode(.inline)
        }
    }
    
}

#Preview {
    CryptoDetailsView(viewModel: CryptoDetailsViewModel(coin: DeveloperPreview.instance.coin))
}

extension CryptoDetailsView {
    
    private var labelHeading : some View {
        getHeadingLabel(text: viewModel.coin.symbol.uppercased())
    }
    
    private var viewGraph: some View {
        ChartView(marketData: viewModel.coinDetails?.marketData ?? MarketData(sparkline7D: SparklineIn7D(price: []), lastUpdated: nil))
        .frame( height: 200)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.appColorTheme.background)
    }
    
    private var viewOverView: some View {
        VStack(alignment: .leading, spacing: 20) {
            getHeadingLabel(text: "OverView")
            labelDescription
            LazyVGrid(columns: gridColumns, alignment: .leading, spacing: spacing, pinnedViews: [], content: {
                ForEach(viewModel.arrOverView) { stat in
                    MarketStatRowView(stat: stat)
                }
            })
        }
    }
    
    private var viewAdditionalDetails: some View {
        VStack(alignment: .leading, spacing: 20) {
            getHeadingLabel(text: "Additional Details")
            LazyVGrid(columns: gridColumns, alignment: .leading, spacing: spacing, pinnedViews: [], content: {
                ForEach(viewModel.arrAdditionalData) { stat in
                    MarketStatRowView(stat: stat)
                }
            })
        }
    }
    
    private var viewHyperLinks: some View {
        VStack(alignment: .leading, spacing: 20) {
            setHyperLink(title: "Website") {
                if let website = viewModel.coinDetails?.links?.homepage?.first {
                    openURL(string: website)
                }
            }
            setHyperLink(title: "Reddit") {
                if let rediitURL = viewModel.coinDetails?.links?.subredditURL {
                    openURL(string: rediitURL)
                }
            }
        }
        .padding(.top, 16)
    }
    
    private var labelDescription : some View {
        VStack(alignment: .leading, spacing: 12) {
            let description = (viewModel.coinDetails?.description?.en ?? "")
            getReadMoreText(text: description)
            Button(action: {
//                withAnimation(.default) {
                    isExpanded.toggle()
//                }
            }, label: {
                Text(isExpanded ? "Read less..." : "Read more...")
                    .foregroundStyle(isExpanded ? Color.appColorTheme.red : Color.blue)
                    .font(.caption)
            })
        }
    }
    
    
    private func getReadMoreText(text: String?) -> some View {
        return Text(text ?? "")
            .lineLimit(isExpanded ? nil : 3)
            .font(.body)
            .bold()
            .foregroundStyle(Color.appColorTheme.secondaryText)
    }
    
    private func getHeadingLabel(text: String) -> some View {
        return Text(text)
            .font(.largeTitle)
            .bold()
            .foregroundStyle(Color.appColorTheme.accent)
    }
    
    private func setHyperLink(title: String, action: @escaping (() -> ())) -> some View {
        return Button {
            action()
        } label: {
            Text(title)
                .font(.headline)
                .foregroundStyle(.link)
        }
        
    }
    
    private func openURL(string: String) {
        guard let url = URL(string: string) else { return }
        UIApplication.shared.open(url)
    }
}
