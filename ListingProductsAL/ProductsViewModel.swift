//
//  ProductsViewModel.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import Foundation

@Observable
@MainActor
class ProductsViewModel<S: LoadProductsService> {
    let loadProductsService: S
    
    var products: [Product] = []
    var isLoading: Bool = false
    var error: Error? = nil
    
    var searchText: String = "apple"
    
    init(service: S) {
        self.loadProductsService = service
    }
    
    func loadProducts(query: String) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let productsResponse = try await loadProductsService.searchProducts(query)
            try Task.checkCancellation()
            self.products = productsResponse.products
        } catch is CancellationError {
            // ignoring cancellation error
        } catch {
            self.error = error
        }
    }
}
