//
//  LoadProductsService.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import Foundation

protocol LoadProductsService {
    func searchProducts(_ query: String) async throws -> ProductsResponse
}

final class LoadProductsServiceImpl: LoadProductsService {
    func searchProducts(_ query: String) async throws -> ProductsResponse {
        try await APIClient.shared.request(url: "https://dummyjson.com/products/search", query: query)
    }
}
