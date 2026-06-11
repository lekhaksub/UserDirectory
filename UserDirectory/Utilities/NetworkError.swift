//
//  NetworkError.swift
//  UserDirectory
//
//  Created by Shubham Lekhak on 11/06/2026.
//


import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case decodingFailed(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The request URL was invalid."
        case .requestFailed:
            return "Could not connect to the server. Please check your connection and try again."
        case .invalidResponse:
            return "The server returned an unexpected response."
        case .decodingFailed:
            return "Could not read the data received from the server."
        }
    }
}
