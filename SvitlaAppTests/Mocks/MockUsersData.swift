//
//  MockUserskData.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

@testable import SvitlaApp

/// Protocol for type-safe mock data generation
protocol MockDataProtocol {
	associatedtype DataType
	static func single(id: Int) -> DataType
	static func multiple(count: Int) -> [DataType]
}

/// Elegant mock data factory for User entities
enum MockUsersData: MockDataProtocol {
	/// Creates a single user with given ID
	static func single(id: Int = 1) -> User {
		User(
			id: id,
			name: "Test User \(id)",
			username: "testuser_\(id)",
			email: "test\(id)@example.com",
			avatar: nil
		)
	}
	
	/// Creates multiple users with sequential IDs
	static func multiple(count: Int = 3) -> [User] {
		(1...count).map { single(id: $0) }
	}
		
	// MARK: - Convenience Accessors
	/// Quick access to standard test users
	static var standard: [User] { multiple(count: 3) }
	
	/// Single default user for simple tests
	static var `default`: User { single() }
}

