//
//  GetProductProtocol.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//
import SwiftUI
import Combine

protocol GetProductProtocol {
    func fetchProducts() async
}

@MainActor
class MainViewModel: ObservableObject, GetProductProtocol {
    
    @Published var products: [Product] = []
    @Published var errorMessage: String?
    
    private let repository: ProductsRepository
    
    init(repository: ProductsRepository) {
        self.repository = repository
    }
    
    func fetchProducts() async {
        do {
            let result = try await repository.fetchProducts()
            try Task.checkCancellation()
            self.products = result
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
