//
//  ProductResponse.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

struct ProductResponse: Codable {
    let data: [Product]
    let pagination: Pagination
}
