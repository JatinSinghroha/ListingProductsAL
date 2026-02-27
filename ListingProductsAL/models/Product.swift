//
//  Product.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import Foundation

struct ProductsResponse: Decodable {
    let products: [Product]
}

struct Product: Decodable, Identifiable, Equatable {
    let id: Int
    let sku: String
    
    let title: String
    let description: String
    let category: String
    
    let price: Double
    let discountPercentage: Double
    
    let rating: Double
    let stock: Int
    
    let images: [String]
}
