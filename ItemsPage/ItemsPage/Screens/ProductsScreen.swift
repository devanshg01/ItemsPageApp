//
//  ProductsScreeb.swift
//  ItemsPage
//
//  Created by Garg, Devansh (623) on 24/11/25.
//

import SwiftUI

struct ProductsScreen: View {
    @StateObject private var vm = ProductsViewModel()
    @State private var searchText: String = ""

    var filteredProducts: [Product] {
        if searchText.isEmpty {
            return vm.products
        } else {
            return vm.products.filter {
                $0.title.lowercased().contains(searchText.lowercased())
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading) {

            Text("Products")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.horizontal)
                .padding(.top)

            // 🔍 Search Box
            TextField("Search products...", text: $searchText)
                .padding(10)
                .background(Color(.systemGray6))   // 🔥 Light Gray Box
                .cornerRadius(10)
                .padding(.horizontal)

            if vm.loading {
                ProgressView("Loading...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

            } else if let error = vm.error {
                Text(error)
                    .foregroundColor(.red)
                    .padding()

            } else {
                List(filteredProducts) { product in
                    HStack(spacing: 15) {

                        if let url = URL(string: product.thumbnail) {
                            AsyncImage(url: url) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 70, height: 70)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text(product.title)
                                .font(.headline)

                            Text(product.description)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(2)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .task {
            await vm.loadProducts()
        }
    }
}

#Preview {
    ProductsScreen()
}
