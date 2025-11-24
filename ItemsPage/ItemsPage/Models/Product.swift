//
//  Product.swift
//  ItemsPage
//
//  Created by Garg, Devansh (623) on 24/11/25.
//

import Foundation

struct ProductResponse: Codable {
    let products: [Product]
}

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let thumbnail: String
}
