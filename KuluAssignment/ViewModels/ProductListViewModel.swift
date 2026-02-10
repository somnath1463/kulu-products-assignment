//
//  ProductListViewModel.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import Foundation

@MainActor
final class ProductListViewModel: ObservableObject {
    
    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var error: NetworkError?
    @Published var showNoData = false
    
    private let apiService: ProductAPIServiceProtocol
    private var currentPage = 0
    private var nextPage: Int?
    private var isFetching = false
    
    init(apiService: ProductAPIServiceProtocol = ProductAPIService()) {
        self.apiService = apiService
    }
    
    func fetchInitialProducts() async {
        currentPage = 0
        products.removeAll()
        await fetchProducts()
    }

    func fetchProducts() async {
        guard !isFetching else { return }

        isFetching = true
        isLoading = true
        error = nil

        do {
            let response = try await apiService.fetchProducts(page: currentPage)
            products.append(contentsOf: response.data)
            nextPage = response.pagination.nextPage
            showNoData = products.isEmpty
            
        } catch let networkError as NetworkError {
            error = networkError
            
        } catch let otherError {
            // Fallback for any unexpected error
            error = NetworkError.randomError(otherError.localizedDescription)
        }
        
        isFetching = false
        isLoading = false
    }

    
    func loadMoreIfNeeded(currentItem: Product) async {
        guard let nextPage,
              currentItem.id == products.last?.id else {
            return
        }
        
        currentPage = nextPage
        await fetchProducts()
    }
}
