//
//  APIService.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//

import Foundation

protocol APIServiceProtocol {
    func fetchUsers() async throws -> [User]
}

final class APIService: APIServiceProtocol {

    private let baseURL = "https://jsonplaceholder.typicode.com/users"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchUsers() async throws -> [User] {
        guard let url = URL(string: baseURL) else {
            throw NetworkError.invalidURL
        }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(from: url)
        } catch {
            throw NetworkError.requestFailed(error)
        }

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }

        do {
            return try JSONDecoder().decode([User].self, from: data)
        } catch {
            throw NetworkError.decodingFailed(error)
        }
    }
}
