//
//  ListingProductsALApp.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import SwiftUI

@main
struct ListingProductsALApp: App {
    var body: some Scene {
        WindowGroup {
            ProductsView(viewModel: ProductsViewModel(service: LoadProductsServiceImpl()))
        }
    }
}
