//
//  NetworkClient.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//
import Foundation

/// Thread-safe network client for API requests
actor NetworkClient: NetworkProtool {
	
	private let session: URLSession
	
	init(session: URLSession = .shared) async {
		self.session = session
	}
	
		/// Performs a generic network request and decodes the response
	func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
		let urlRequest = try await endpoint.buildURLRequest()
		let (data, response) = try await session.data(for: urlRequest)
		
		guard let httpResponse = response as? HTTPURLResponse else {
			print("❌ [NetworkClient] Invalid response type")
			throw APIError.invalidResponse
		}
		
		guard (200...299).contains(httpResponse.statusCode) else {
			if httpResponse.statusCode == 401 {
				print("❌ [NetworkClient] Unauthorized")
				throw APIError.unauthorized
			}
			print("❌ [NetworkClient] Server error: \(httpResponse.statusCode)")
			throw APIError.serverError(statusCode: httpResponse.statusCode)
		}
		
		do {
			let decoder = JSONDecoder()
			decoder.keyDecodingStrategy = .convertFromSnakeCase
			let decoded = try decoder.decode(T.self, from: data)
			return decoded
		} catch {
			if let decodingError = error as? DecodingError {
				switch decodingError {
					case .keyNotFound(let key, let context):
						print("❌ Key not found: \(key.stringValue) - \(context.debugDescription)")
					case .typeMismatch(let type, let context):
						print("❌ Type mismatch: \(type) - \(context.debugDescription)")
					case .valueNotFound(let type, let context):
						print("❌ Value not found: \(type) - \(context.debugDescription)")
					case .dataCorrupted(let context):
						print("❌ Data corrupted: \(context.debugDescription)")
					@unknown default:
						print("❌ Unknown decoding error")
				}
			}
			throw APIError.decodingFailed
		}
	}
}
