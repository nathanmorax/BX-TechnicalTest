//
//  NetworkProtocol.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//
import SwiftUI

import Foundation

protocol NetworkProtocol {
    func fetch<T: Decodable>(_ url: URL) async throws -> T
    func fetch<T: Decodable>(_ endPoint: APIEndPoint) async throws -> T
}

extension NetworkProtocol {
    func fetch<T: Decodable>(_ endPoint: APIEndPoint) async throws -> T {
        let url = try endPoint.url()
        return try await fetch(url)
    }
}
