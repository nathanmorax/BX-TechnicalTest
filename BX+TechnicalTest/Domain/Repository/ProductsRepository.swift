//
//  ProductsRepository.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//
import SwiftUI


final class ProductsRepository {
    
    private let networkManager: NetworkProtocol
    
    init(networkManager: NetworkProtocol) {
        self.networkManager = networkManager
    }
    
    func fetchProducts() async throws -> [Product] {
        let response: ProductsResponse = try await networkManager.fetch(.listProducts)
        return response.products
    }
}
