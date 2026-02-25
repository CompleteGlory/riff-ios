//
//  NetworkResponse.swift
//  riff-ios
//
//  Created by Magd on 25/02/2026.
//

import SwiftUI

// MARK: - NetworkError.swift

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case unauthorized
    case unknown(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:          return "Invalid URL"
        case .noData:              return "No data received"
        case .decodingError:       return "Failed to decode response"
        case .serverError(let c):  return "Server error: \(c)"
        case .unauthorized:        return "Session expired, please log in again"
        case .unknown(let msg):    return msg
        }
    }
}
