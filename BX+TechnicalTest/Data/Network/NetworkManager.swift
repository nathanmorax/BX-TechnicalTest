//
//  NetworkManager.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//

import Foundation
import Combine


final class NetworkManager: NetworkProtocol {
    
    private let urlSession: URLSession
    private let decoder = JSONDecoder()
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
    
    func fetch<T>(_ url: URL) async throws -> T where T : Decodable {
        let (data, response) = try await urlSession.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            
            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0
            
            switch statusCode {
            case 400...499:
                throw ServiceErrors.internalError(statusCode)
            default:
                throw ServiceErrors.serverError(statusCode)
            }
        }
        
        let result = try decoder.decode(T.self, from: data)
        return result
    }
}
