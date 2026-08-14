//
//  PortfolioDataService.swift
//  CryptoApp
//
//  Created by Bhavya on 10/12/24.
//

import Foundation
import Combine
import CoreData

class PortfolioDataService {
    
    private let container: NSPersistentContainer
    private let containerName: String = "PortfolioContainer"
    private let entityName: String = "PortfolioEntity"
    
    @Published var arrPortfolioEntity: [PortfolioEntity] = []
    
    init() {
        self.container = NSPersistentContainer.init(name: containerName)
        container.loadPersistentStores { [weak self] _, error in
            if let error = error {
                print("Error while loading \(String(describing: self?.containerName)) container ", error.localizedDescription)
            }
            self?.fetchPortfolio() 
        }
    }
    
     func updatePortfolio(coin: CoinModel, amount: Double) {
        if let entity = arrPortfolioEntity.first(where: { $0.coinId == coin.id }) {
            if amount > 0 {
                updateAmount(entity: entity, amount: amount)
            } else {
                delete(entity: entity)
            }
        } else {
            addCoinToPortfolio(coin: coin, amount: amount)
        }
    }
    
    private func fetchPortfolio() {
        let request = NSFetchRequest<PortfolioEntity>(entityName: entityName)
        do {
            let results = try container.viewContext.fetch(request)
            self.arrPortfolioEntity = results
        } catch let error {
            print("Error while fetching \(self.entityName) entity ", error.localizedDescription)
        }
    }
    
    private func updateAmount(entity: PortfolioEntity, amount: Double) {
        entity.amount = amount
        applyChanges()
    }
    
    private func addCoinToPortfolio(coin: CoinModel, amount: Double) {
        let entity = PortfolioEntity(context: container.viewContext)
        entity.coinId = coin.id
        entity.amount = amount
        applyChanges()
    }
    
    private func delete(entity: PortfolioEntity) {
        container.viewContext.delete(entity)
        applyChanges()
    }
    
    private func save() {
        do {
            try container.viewContext.save()
        } catch {
            print("Error while saving to Coredata.", error.localizedDescription)
        }
    }
    
    private func applyChanges() {
        save()
        fetchPortfolio()
    }
}
