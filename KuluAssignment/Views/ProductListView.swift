//
//  ProductListView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import SwiftUI

struct ProductListView: View {
    
    @StateObject private var viewModel = ProductListViewModel()
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Products")
                .task {
                    if !viewModel.isProductFetched {
                        await viewModel.fetchInitialProducts()
                    }
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        if let error = viewModel.error {
            ErrorView(error: error) {
                Task { await viewModel.fetchInitialProducts() }
            }
        } else if viewModel.isLoading && viewModel.products.isEmpty {
            LoaderView()
        } else if viewModel.showNoData {
            NoDataView()
        } else {
            List {
                ForEach(viewModel.products) { product in
                    NavigationLink {
                        ProductDetailView(product: product)
                    } label: {
                        ProductView(product: product)
                            .onAppear {
                                viewModel.loadMoreIfNeeded(currentItem: product)
                            }
                    }
                }
                
                if viewModel.isLoading {
                    LoaderView()
                        .frame(maxWidth: .infinity)
                }
            }
        }
    }
}
