//
//  PaginationExampleViewModel.swift
//  InstagramClone
//
//  Created by CP on 07/11/2025.
//

import Foundation

struct Coin: Identifiable, Codable {
    let id: String;
    let name: String;
    let symbol: String;
    let image: String;
    let currentPrice: Double;
    let priceChange24H, priceChangePercentage24H : Double;
    let marketCapRank: Int
    var imageUrl: URL? {
        return URL(string: image)
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name , symbol, image
        case currentPrice = "current_price"
        case marketCapRank = "market_cap_rank"
        case priceChange24H = "price_change_24h"
        case priceChangePercentage24H = "price_change_percentage_24h"
    }
}

enum CoinError: Error, LocalizedError {
    case invalidUrl
    case serverError
    case invalidData
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            return "";
        case .serverError:
            return "There was an error with server, please try again"
        case .invalidData:
            return "the coin data is invalid, please try again later"
        case .unknown(let error):
            return error.localizedDescription
        }
    }
}

extension Coin {
    static var sample = Coin(id: "Bitcoin", name: "Bitcoin", symbol: "BTC", image: "", currentPrice: 16700, priceChange24H: 200, priceChangePercentage24H: 2.0, marketCapRank: 1)
}



class PaginationExampleViewModel: ObservableObject {
    @Published var coins: [Coin] = []
    @Published var error: Error?
    
    let BASE_URL="https://api.coingecko.com/api/v3/coins/";
    
    var urlString:String  {
        return "\(self.BASE_URL)market?vs_currency=usd&order=market_cap_desc&per_page=50&page=1&price_change_percentage=24h"
    }
    
    init(){
        loadData()
    }
    
}

extension PaginationExampleViewModel {
    func fetchCoinAsync() async throws {
        do {
            guard let url = URL(string: urlString) else {
                throw CoinError.invalidUrl
            }
            
            let (data, response) = try await URLSession.shared.data(from: url)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw CoinError.serverError }
            guard let coins = try? JSONDecoder().decode([Coin].self, from: data) else { throw CoinError.invalidData}
            self.coins.append(contentsOf: coins)
            print(coins)
        } catch  {
            throw CoinError.unknown(error)
        }
        
    }
    
    func loadData() {
        Task(priority: .medium) {
            print("pagination example view Model init")

            try await fetchCoinAsync()
        }
    }
}
