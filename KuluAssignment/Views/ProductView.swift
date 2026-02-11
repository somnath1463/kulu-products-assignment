//
//  ProductView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import Kingfisher
import SwiftUI

struct ProductView: View {
    let product: Product
    
    var body: some View {
        HStack(spacing: 12) {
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
                .frame(width: 90, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.title)
                    .font(.headline)
                Text(product.description)
                    .font(.body)
                
                Text(product.category)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.subheadline)
            }
        }
    }
}

