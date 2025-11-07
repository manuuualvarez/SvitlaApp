//
//  Endpoint.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//
import Foundation

/// Represents an API endpoint with its configuration
struct Endpoint {
	let path: String
	let queryItems: [URLQueryItem]?
	let headers: [String: String]?
	
	init(path: String, queryItems: [URLQueryItem]? = nil, headers: [String: String]? = nil) {
		self.path = path
		self.queryItems = queryItems
		self.headers = headers
	}
	
	/// Base URL for the API
	let baseURL = "https://northamerica-northeast1-league-engineering-hiring.cloudfunctions.net/mobile-challenge-api"
	
	/// Constructs the complete URL request
	func buildURLRequest() throws -> URLRequest {
		guard var components = URLComponents(string: baseURL + path) else {
			throw APIError.invalidURL
		}
		
		components.queryItems = queryItems
		
		guard let url = components.url else {
			throw APIError.invalidURL
		}
		
		var request = URLRequest(url: url)
		headers?.forEach { key, value in
			request.setValue(value, forHTTPHeaderField: key)
		}
		
		return request
	}
}

// MARK: - Endpoint Factory
extension Endpoint {
	static func login(username: String? = nil, password: String? = nil) -> Endpoint {
		var headers: [String: String]?
		
		if let username = username, let password = password {
			let credentials = "\(username):\(password)"
			if let credentialsData = credentials.data(using: .utf8) {
				let base64Credentials = credentialsData.base64EncodedString()
				headers = ["Authorization": "Basic \(base64Credentials)"]
			}
		}
		
		return Endpoint(path: "/login", headers: headers)
	}
	
	static func users(apiKey: String) -> Endpoint {
		Endpoint(path: "/users", headers: ["x-access-token": apiKey])
	}
	
	static func posts(apiKey: String, userId: Int? = nil) -> Endpoint {
		let queryItems = userId.map { [URLQueryItem(name: "userId", value: String($0))] }
		return Endpoint(path: "/posts", queryItems: queryItems, headers: ["x-access-token": apiKey])
	}
}
