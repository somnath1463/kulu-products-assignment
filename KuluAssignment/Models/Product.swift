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

extension ProductSpecs {
    
    var displayableSpecs: [(key: String, value: String)] {
        var items: [(String, String)] = []
        
        if let color { items.append(("Color", color)) }
        if let weight { items.append(("Weight", weight)) }
        if let storage { items.append(("Storage", storage)) }
        if let battery { items.append(("Battery", battery)) }
        if let waterproof { items.append(("Waterproof", waterproof ? "Yes" : "No")) }
        if let screen { items.append(("Screen", screen)) }
        if let ram { items.append(("RAM", ram)) }
        if let capacity { items.append(("Capacity", capacity)) }
        if let output { items.append(("Output", output)) }
        if let connection { items.append(("Connection", connection)) }
        
        return items
    }
}

// MARK: - ProductRating

struct ProductRating: Codable {
    let rate: Double
    let count: Int
}
