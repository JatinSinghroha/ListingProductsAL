//
//  APIClient.swift
//  ListingProductsAL
//
//  Created by Jatin Singhroha on 27/02/26.
//

import Foundation

final class APIClient {
    static let shared = APIClient()
    
    private init() {}
    
    func request<T: Decodable>(url: String, query: String) async throws -> T {
        guard var url = URL(string: "https://dummyjson.com/products/search") else {
            throw APIError.invalidURL
        }
        url.append(queryItems: [URLQueryItem(name: "q", value: query)])
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode >= 200, httpResponse.statusCode < 300 else {
            throw APIError.requestFailed
        }
        
        do {
            let apiResponse = try JSONDecoder().decode(T.self, from: data)
            return apiResponse
        } catch {
            throw APIError.decodingError
        }
    }
}

enum APIError: String, Error, LocalizedError {
    case invalidURL
    case decodingError
    case requestFailed
    
    var errorDescription: String? {
        return rawValue
    }
}
