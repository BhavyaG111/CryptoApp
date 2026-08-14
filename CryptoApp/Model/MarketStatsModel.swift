//
//  MarketStatsModel.swift
//  CryptoApp
//
//  Created by Bhavya on 04/12/24.
//

import Foundation

struct MarketStatsModel: Codable, Identifiable {
    
    let id: String = UUID().uuidString
    let title: String?
    let value: String?
    let percentageChange: Double?

    init(title: String?, value: String?, percentageChange: Double?) {
        self.title = title
        self.value = value
        self.percentageChange = percentageChange
    }
    
    enum CodingKeys: String, CodingKey {
        case title, value, percentageChange, id
    }
}
