//
//  ProductDetailView.swift
//  BX+TechnicalTest
//
//  Created by Jesus Mora on 18/02/26.
//
import SwiftUI

struct ProductDetailView: View {
    
    let product: Product
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    TabView {
                        ForEach(product.images, id: \.self) { imageURL in
                            AsyncImage(url: imageURL) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 350)
                                        .clipped()
                                        
                                case .failure:
                                    Image(systemName: "photo")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 200)
                                        
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        }
                    }
                    .frame(height: 350)
                    .tabViewStyle(.page)
                    
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text(product.title)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text("$\(product.price, specifier: "%.2f")")
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .foregroundColor(.blue)
                        
                        Divider()
                        
                        Text("Description")
                            .font(.headline)
                        
                        Text(product.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 100)
            }
            
            VStack {
                Button(action: {}) {
                    Text("Add to Cart")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(16)
                        .shadow(radius: 8)
                }
                .padding()
                .background(.ultraThinMaterial)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }
}

