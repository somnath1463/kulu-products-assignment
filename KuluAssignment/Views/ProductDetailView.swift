//
//  ProductDetailView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import SwiftUI
import Kingfisher

struct ProductDetailView: View {
    let product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                KFImage(URL(string: product.image))
                    .placeholder {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.15))
                        
                        Image(systemName: "lock.laptopcomputer")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                    }
                    .retry(maxCount: 3, interval: .seconds(2))
                    .onFailure { error in
                        print("Image load failed: \(error)")
                    }
                    .resizable()
                    .scaledToFill()
                    .frame(height: 100)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                
                Text(product.title)
                    .font(.title)
                    .bold()
                
                Text(product.category.uppercased())
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.title2)
                    .foregroundColor(.green)
                RatingStarsView(rating: product.rating.rate)
                
                Text("(\(product.rating.count) reviews)")
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Text(product.description)
                    .font(.body)
                Divider()
                
                Text("Specifications")
                    .font(.headline)
                
                ForEach(product.specs.displayableSpecs, id: \.key) { spec in
                    HStack {
                        Text(spec.key)
                            .fontWeight(.medium)
                        
                        Spacer()
                        
                        Text(spec.value)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
