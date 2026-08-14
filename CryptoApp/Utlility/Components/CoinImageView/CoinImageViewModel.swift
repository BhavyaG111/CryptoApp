//
//  CoinImageViewModel.swift
//  CryptoApp
//
//  Created by Bhavya on 03/12/24.
//

import Foundation
import UIKit

class CoinImageViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    @Published var isLoading: Bool = false
    private let coin: CoinModel
    private let folderName = "CoinImages"
    
    init(coin: CoinModel) {
        self.coin = coin
        isLoading = true
        fetchImage()
    }
    
    private func fetchImage() {
        if let saveImage = LocalFileManager.instance.getImage(imageName: coin.id, folderName: folderName) {
            self.image = saveImage
            self.isLoading = false
        } else {
            downloadImage()
        }
    }
    
    private func downloadImage() {
        RestManager.getImage(urlString: coin.image) { [weak self] receivedImage in
            self?.image = receivedImage
            self?.isLoading = false
            if let receivedImage = receivedImage, let imageName = self?.coin.id, let folderName = self?.folderName {
                LocalFileManager.instance.saveImage(image: receivedImage, imageName: imageName, folderName: folderName)
            }
        }
    }
}
