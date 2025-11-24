//
//  ProductsViewModel.swift
//  ItemsPage
//
//  Created by Garg, Devansh (623) on 24/11/25.
//

import Foundation

final class ProductsViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var loading = false
    @Published var error: String?

    func loadProducts() async {
        loading = true
        error = nil

        do {
            let result = try await APIService.shared.fetchProducts()
            self.products = result
        } catch {
            self.error = error.localizedDescription
        }

        loading = false
    }
}
