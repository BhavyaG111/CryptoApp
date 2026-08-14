//
//  ChartView.swift
//  CryptoApp
//
//  Created by Bhavya on 30/12/24.
//

import SwiftUI

struct ChartView: View {
    
    private let chartData: [Double]
    private let chartHeight: CGFloat = 200
    private let maxY: Double
    private let minY: Double
    private var lineColor: Color = Color.appColorTheme.accent
    private let strStartDate: String
    private let strEndDate: String
    @State private var percentage: CGFloat = 0
    
    init(marketData: MarketData) {
        self.chartData = marketData.sparkline7D?.price ?? []
        self.maxY = chartData.max() ?? 100
        self.minY = chartData.min() ?? 0
        let priceChange = chartData.last ?? 0 - (chartData.first ?? 0)
        lineColor = priceChange > 0 ? Color.appColorTheme.green : Color.appColorTheme.red
        let endDate = (marketData.lastUpdated)?.toDate ?? Date()
        let dayComp = DateComponents(day: -7)
        let strtDate = Calendar.current.date(byAdding: dayComp, to: endDate) ?? Date()
        strEndDate = (marketData.lastUpdated)?.toDateString ?? ""
        strStartDate = strtDate.dateString("MMM dd yyyy")
    }
    
    var body: some View {
        //  viewUsingHStack
        viewChart
            .frame(height: 200)
            .background(
                viewChartBackground
            )
            .overlay(alignment: .leading) {
                viewChartOverlay
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0 ) {
                    withAnimation(.linear(duration: 2.0)) {
                        percentage = 1
                    }
                }
            }
    }
}

#Preview {
    ChartView(marketData: MarketData(sparkline7D: SparklineIn7D(price: [2.1682052647728347, 2.1551741109513745, 2.1764685082071304, 2.2360824242744606, 2.229002867722421, 2.2604677574903103, 2.2590323001336934]), lastUpdated: "2024-12-30T18:53:21.799Z"))
}

extension ChartView {
    
    private var viewUsingHStack: some View {
        HStack(alignment: .bottom, spacing: 0) {
            ForEach(chartData, id: \.self) { value in
                let pathWidth = UIScreen.main.bounds.width/CGFloat(chartData.count)
                let pathHeight = (value/(chartData.max() ?? 1)) * chartHeight
                Rectangle()
                    .foregroundStyle(.clear)
                    .frame(width: pathWidth)
                    .frame(height: pathHeight)
                    .overlay(alignment: .top, content: {
                        Rectangle()
                            .foregroundStyle(.blue)
                            .frame(width: pathWidth)
                            .frame(height: 2)
                    })
            }
        }
        .frame(width: UIScreen.main.bounds.width)
        .frame(height: chartHeight + 100)
        .background(Color.appColorTheme.accent)
    }
    
    private var viewChart: some View {
        GeometryReader { geomatry in
            Path { path in
                for index in chartData.indices {
                    let pointY = (1 - ((chartData[index] - minY) / (maxY - minY))) * geomatry.size.height
                    if index == 0 {
                        path.move(to: CGPoint(x: 0, y: pointY))
                    } else {
                        let pointX = CGFloat(index) * ((geomatry.size.width)/CGFloat(chartData.count))
                        path.addLine(to: CGPoint(x: pointX, y: pointY))
                    }
                }
            }
            .trim(from: 0, to: percentage)
            .stroke(lineColor, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
            .shadow(color: lineColor, radius: 10)
            .shadow(color: lineColor.opacity(0.5), radius: 10, x: 0, y: 10)
            .shadow(color: lineColor.opacity(0.5), radius: 10, x: 0, y: 10)
            
        }
    }
    
    private var viewChartBackground: some View {
        VStack {
            Divider()
            Spacer()
            Divider()
            Spacer()
            Divider()
        }
    }
    
    private var viewChartOverlay: some View {
        VStack(alignment: .leading) {
            VStack(alignment: .leading) {
                Text(maxY.formattedWithAbbreviations())
                Spacer()
                Text(((maxY - minY)/2).formattedWithAbbreviations())
                Spacer()
                Text(minY.formattedWithAbbreviations())
            }
            HStack {
                Text(strEndDate)
                Spacer()
                Text(strStartDate)
            }
        }
        .font(.caption)
        .foregroundStyle(Color.appColorTheme.secondaryText)
        .padding(.horizontal)
    }
}
