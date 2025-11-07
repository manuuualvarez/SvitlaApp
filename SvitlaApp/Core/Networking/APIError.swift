//
//  APIError.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

/// Represents possible network and API errors
enum APIError: LocalizedError {
	case invalidURL
	case invalidResponse
	case unauthorized
	case decodingFailed
	case networkError(Error)
	case serverError(statusCode: Int)
	case unknown
	
	var errorDescription: String? {
		switch self {
		case .invalidURL:
			return "The URL is invalid"
		case .invalidResponse:
			return "Invalid response from server"
		case .unauthorized:
			return "Unauthorized access"
		case .decodingFailed:
			return "Failed to decode response"
		case .networkError(let error):
			return "Network error: \(error.localizedDescription)"
		case .serverError(let statusCode):
			return "Server error with status code: \(statusCode)"
		case .unknown:
			return "An unknown error occurred"
		}
	}
}
