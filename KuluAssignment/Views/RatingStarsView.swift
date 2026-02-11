//
//  RatingStarsView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import SwiftUI

struct RatingStarsView: View {
    
    let rating: Double
    let maxRating: Int = 5
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<maxRating, id: \.self) { index in
                Image(systemName: starType(for: index))
                    .foregroundColor(.yellow)
            }
            
            Text(String(format: "%.1f", rating))
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
    
    private func starType(for index: Int) -> String {
        if rating >= Double(index + 1) {
            return "star.fill"
        } else if rating > Double(index) {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }
}

