//
//  Untitled.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

/// Protocol for authentication operations
protocol AuthRepositoryProtocol {
	func login(username: String?, password: String?) async throws -> String
}

/// Protocol for user operations
protocol UserRepositoryProtocol {
	func fetchUsers(apiKey: String) async throws -> [User]
}

/// Protocol for post operations
protocol PostRepositoryProtocol {
	func fetchPosts(apiKey: String, userId: Int?) async throws -> [Post]
}
