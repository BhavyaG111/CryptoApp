//
//  LocalFileManager.swift
//  CryptoApp
//
//  Created by Bhavya on 03/12/24.
//

import Foundation
import UIKit

class LocalFileManager {
    
    static let instance: LocalFileManager = LocalFileManager()
    
    private init() {
        
    }
    
    func saveJSON<T: Encodable>(_ object: T, folderName: String, fileName: String) {
        createFolderIfNeeded(folderName: folderName)
        guard let url = getFileURL(fileName: fileName, folderName: folderName) else { return }
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(object)
            if FileManager.default.fileExists(atPath: url.path) {
                try FileManager.default.removeItem(at: url)
            }
            FileManager.default.createFile(atPath: url.path, contents: data, attributes: nil)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func retrieve<T: Decodable>(folderName: String, fileName: String, as type: T.Type) -> T? {
        guard let url = getFileURL(fileName: fileName, folderName: folderName) else { return nil }
        if !FileManager.default.fileExists(atPath: url.path) {
            print("File at path \(url.path) does not exist!")
            return nil
        }
        
        if let data = FileManager.default.contents(atPath: url.path) {
            let decoder = JSONDecoder()
            do {
                let model = try decoder.decode(type, from: data)
                return model
            } catch {
                print(error.localizedDescription)
                return nil
            }
        } else {
            print("No data at \(url.path)!")
            return nil
        }
    }
    
    
    func saveImage(image: UIImage, imageName: String, folderName: String) {
        createFolderIfNeeded(folderName: folderName)
        guard let imageData = image.pngData(), let url = getImageURL(imageName: imageName, folderName: folderName) else { return }
        do {
            try imageData.write(to: url)
        } catch let error {
            print("Error writing Image : ", error.localizedDescription)
        }
    }
    
    func getImage(imageName: String, folderName: String) -> UIImage? {
        guard let imageURL = getImageURL(imageName: imageName, folderName: folderName), FileManager.default.fileExists(atPath: imageURL.path(percentEncoded: false)) else { return nil  }
        return UIImage(contentsOfFile: imageURL.path(percentEncoded: false))
    }
    
    private func createFolderIfNeeded(folderName: String) {
        guard let folderURL = getURLForFolder(folderName: folderName) else { return }
        if !FileManager.default.fileExists(atPath: folderURL.path(percentEncoded: false)) {
            do {
                try FileManager.default.createDirectory(at: folderURL.absoluteURL, withIntermediateDirectories: true, attributes: nil)
            } catch let error {
                print("Error while creating Folder : ", error.localizedDescription)
            }
        }
    }
    
    private func getURLForFolder(folderName: String) -> URL? {
        guard let url = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first else { return nil }
        return url.appendingPathComponent(folderName)
    }
    
    private func getImageURL(imageName: String, folderName: String) -> URL? {
        guard let folderURL = getURLForFolder(folderName: folderName) else { return nil }
        return folderURL.appendingPathComponent(imageName + ".png")
    }
    
    private func getFileURL(fileName: String, folderName: String) -> URL? {
        guard let folderURL = getURLForFolder(folderName: folderName) else { return nil }
        return folderURL.appendingPathComponent(fileName + ".json")
    }
    
}
