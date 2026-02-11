//
//  ErrorView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import SwiftUI

struct ErrorView: View {
    
    let error: NetworkError
    let retryAction: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            
            Image(systemName: iconName)
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text(title)
                .font(.title3)
                .bold()
            
            Text(error.localizedDescription)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
            
            Button(action: retryAction) {
                Text("Retry")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
    
    private var iconName: String {
        switch error {
        case .noInternet:
            return "wifi.slash"
        default:
            return "exclamationmark.triangle"
        }
    }
    
    private var title: String {
        switch error {
        case .noInternet:
            return "No Internet Connection"
        default:
            return "Something Went Wrong"
        }
    }
}
