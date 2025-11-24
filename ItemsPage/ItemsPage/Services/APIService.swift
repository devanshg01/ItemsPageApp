//
//  NetworkService.swift
//  ItemsPage
//
//  Created by Garg, Devansh (623) on 24/11/25.
//

import Foundation

final class APIService {
    static let shared = APIService()
    private init() {}

    func fetchProducts() async throws -> [Product] {
        guard let url = URL(string: "https://dummyjson.com/products") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(ProductResponse.self, from: data)
        return decoded.products
    }
}
