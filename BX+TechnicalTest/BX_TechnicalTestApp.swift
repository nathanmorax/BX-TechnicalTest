//
//  BX_TechnicalTestApp.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//

import SwiftUI

@main
struct BX_TechnicalTestApp: App {
    var body: some Scene {
        WindowGroup {
            ProductView(repository: ProductsRepository(networkManager: NetworkManager()))
        }
    }
}
