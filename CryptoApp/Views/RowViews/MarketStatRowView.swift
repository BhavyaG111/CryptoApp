//
//  HeaderCellView.swift
//  CryptoDemoApp
//
//  Created by Bhavya on 17/11/24.
//

import SwiftUI

struct MarketStatRowView: View {
    
    let stat: MarketStatsModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(stat.title ?? "")
                .foregroundStyle(Color.appColorTheme.secondaryText)
                .font(.caption)
            
            Text(stat.value ?? "")
                .foregroundStyle(Color.appColorTheme.accent)
                .font(.headline)
            
            HStack {
                Image(systemName: (stat.percentageChange ?? 0) > 0.0 ? "arrowtriangle.up.fill" : "arrowtriangle.down.fill")
                    .font(.caption2)

                Text("\((stat.percentageChange ?? 0).numberAsString)%")
                    .font(.caption)
                    .bold()
            }
            .foregroundStyle((stat.percentageChange ?? 0) > 0 ? Color.appColorTheme.green : Color.appColorTheme.red)
            .opacity(stat.percentageChange == nil ? 0 : 1)
        }
    }
}

#Preview {
    Group {
        MarketStatRowView(stat: DeveloperPreview.instance.stat1)
        MarketStatRowView(stat: DeveloperPreview.instance.stat2)
        MarketStatRowView(stat: DeveloperPreview.instance.stat3)
    }
        .previewLayout(.sizeThatFits)
    
}
