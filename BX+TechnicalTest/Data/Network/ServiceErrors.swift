//
//  ServiceErrors.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//

enum ServiceErrors: Error {
    case internalError(_ statusCode: Int)
    case serverError(_ statusCode: Int)
}
