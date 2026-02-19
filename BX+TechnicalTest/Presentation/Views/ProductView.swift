//
//  ContentView.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//

import SwiftUI

struct ProductView: View {
    
    @StateObject private var viewModel: MainViewModel
    
    init(repository: ProductsRepository) {
        _viewModel = StateObject(
            wrappedValue: MainViewModel(repository: repository)
        )
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.products) { product in
                        NavigationLink {
                            ProductDetailView(product: product)
                        } label: {
                            ProductCardView(product: product)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Products")
        }
        .task {
            await viewModel.fetchProducts()
        }
    }
}

//#Preview {
//    ContentView(repository: PhotosRepository(networkManager: NetworkManager()))
//}

