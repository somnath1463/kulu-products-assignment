//
//  ProductAPIService.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import Foundation

protocol ProductAPIServiceProtocol {
    func fetchProducts(page: Int) async throws -> ProductResponse
}

final class ProductAPIService: ProductAPIServiceProtocol {
    private let urlSession: URLSession

    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
    
    func fetchProducts(page: Int) async throws -> ProductResponse {
        let urlString = "https://fakeapi.net/products?page=\(page)&limit=10&category=electronics"
        
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        do {
            let (data, response) = try await urlSession.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  200..<300 ~= httpResponse.statusCode else {
                throw NetworkError.serverError
            }
            
            let decoded = try JSONDecoder().decode(ProductResponse.self, from: data)
            return decoded
            
        } catch is URLError {
            throw NetworkError.noInternet
        } catch {
            throw NetworkError.decodingError
        }
    }
}

