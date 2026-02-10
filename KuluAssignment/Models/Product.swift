//
//  Product.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

// MARK: - Product

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let brand: String
    let stock: Int
    let image: String
    let specs: ProductSpecs
    let rating: ProductRating
}

// MARK: - ProductSpecs

struct ProductSpecs: Codable {
    let color: String?
    let weight: String?
    let storage: String?
    let battery: String?
    let waterproof: Bool?
    let screen: String?
    let ram: String?
    let capacity: String?
    let output: String?
    let connection: String?
}

// MARK: - ProductRating

struct ProductRating: Codable {
    let rate: Double
    let count: Int
}
