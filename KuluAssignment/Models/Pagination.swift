//
//  Pagination.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

struct Pagination: Codable {
    let page: Int
    let limit: Int
    let total: Int
}

extension Pagination {
    var hasMorePages: Bool {
        (page * limit) <= total
    }

    /// Next page index if available
    var nextPage: Int? {
        hasMorePages ? page + 1 : nil
    }
}
