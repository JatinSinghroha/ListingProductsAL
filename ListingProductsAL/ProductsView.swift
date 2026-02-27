//
//  ProductsView.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import SwiftUI

struct ProductsView: View {
    @State var viewModel: ProductsViewModel<LoadProductsServiceImpl>
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                if viewModel.isLoading {
                    ProgressView()
                } else if viewModel.products.isEmpty {
                    Text("No Products")
                } else {
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(viewModel.products) { product in
                            VStack {
                                AsyncImage(url: URL(string:product.images.first ?? "")) { phase in
                                    switch phase {
                                        case .empty:
                                            ProgressView()
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFill()
                                        case .failure(_):
                                            Image(systemName: "")
                                        default:
                                            EmptyView()
                                    }
                                }
                                Text(product.title)
                                    .multilineTextAlignment(.center)
                            }
                        }
                    }
                }
            }
            .searchable(text: $viewModel.searchText)
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .task(id: viewModel.searchText) {
                await viewModel.loadProducts(query: viewModel.searchText)
            }
            .navigationTitle("Products")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ProductsView(viewModel: ProductsViewModel(service: LoadProductsServiceImpl()))
}
