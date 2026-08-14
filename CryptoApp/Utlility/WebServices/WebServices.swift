//
//  WebServices.swift
//  CryptoApp
//
//  Created by Bhavya on 03/12/24.
//

import Foundation
import Combine
import UIKit

enum EndPoint {
    // Properties
    static var baseURL = "https://api.coingecko.com/api/v3"
    var url: String { return EndPoint.baseURL + self.endPoint }
    
    // Enum cases
    case coinList
    case global
    case coinDetail(coinId: String)
    
    var endPoint: String {
        switch self {
        case .coinList:
            return "/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=250&page=1&sparkline=true&price_change_percentage=24h"
        case .global:
            return "/global"
        case .coinDetail(let coinId):
            return "/coins/\(coinId)?sparkline=true"
        }
    }
}

class RestManager {
    
    static var cancellables: Set<AnyCancellable> =  Set<AnyCancellable>()
    
    enum NetworkingError: LocalizedError {
        
        case badURLResponse(url: URL)
        case unknown
        
        var errorDescription: String? {
            switch self {
            case .badURLResponse(let url): return "Bad Response from server. URL : \(url)"
            case .unknown: return "Known error occured!"
            }
        }
    }
    
    static func makeRequest<T: Codable>(endPoint: EndPoint, ofType: T.Type, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: endPoint.url) else { return }
        // 1. Create Publisher
        // 2. Subscribe publihser on Background thread
        // 3. recieve on Main thread
        // 4. tryMap (check data)
        // 5. Decode data into custom model
        // 6. Sink : User items in our app
        // 7. Cancel : if needed
        var request = URLRequest(url: url)
        //        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.cachePolicy = .returnCacheDataElseLoad // Use cached data if available
        URLSession.shared.dataTaskPublisher(for: request)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .tryMap { try self.handleOutput(output: $0, url: url) }
            .eraseToAnyPublisher()
            .decode(type: ofType, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
        //            .replaceError(with: []) // if you wanna show empty data in place of error
            .sink(receiveCompletion: handleCompletion) { response in
                completion(.success(response))
            }
            .store(in: &cancellables)
    }
    
    static func getImage(urlString: String, completion: @escaping (UIImage?) -> Void) {
        guard let url = URL(string: urlString) else { return }
        // 1. Create Publisher
        // 2. Subscribe publihser on Background thread
        // 3. recieve on Main thread
        // 4. tryMap (check data)
        // 5. Decode data into custom model
        // 6. Sink : User items in our app
        // 7. Cancel : if needed
        
        URLSession.shared.dataTaskPublisher(for: url)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .tryMap { output -> UIImage? in
                return UIImage(data: output.data)
            }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
        //            .replaceError(with: []) // if you wanna show empty data in place of error
            .sink(receiveCompletion: handleCompletion) { response in
                completion(response)
            }
            .store(in: &cancellables)
    }
    
    private static func handleOutput(output: URLSession.DataTaskPublisher.Output, url: URL) throws -> Data {
        guard let response = output.response as? HTTPURLResponse,
              response.statusCode >= 200 && response.statusCode < 300 else {
            throw NetworkingError.badURLResponse(url: url)
        }
        return output.data
    }
    
    private static func handleCompletion(completion: Subscribers.Completion<any Error> ) {
        switch completion {
        case .finished :
            break
        case .failure(let error):
            print("error : ", error)
        }
    }
}
