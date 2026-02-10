//
//  NetworkError.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//
import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noInternet
    case serverError
    case decodingError
    case randomError(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noInternet:
            return "No Internet Connection"
        case .serverError:
            return "Server Error"
        case .decodingError:
            return "Failed to parse data"
        case .randomError(let localizedDescription):
            return "\(localizedDescription)"
        }
    }
}
