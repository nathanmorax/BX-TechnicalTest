//
//  APIEndPoint.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//
import Foundation

enum APIEndPoint {
    case listProducts
    case productDetail(id: Int)

    private var baseURL: String {
        "https://dummyjson.com"
    }

    private var path: String {
        switch self {
        case .listProducts:
            return "/products"

        case .productDetail(let id):
            return "/products/\(id)"
        }
    }

    func url() throws -> URL {
        guard let url = URL(string: baseURL + path) else {
            throw URLError(.badURL)
        }
        return url
    }
}
