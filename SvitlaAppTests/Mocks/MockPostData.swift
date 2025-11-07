//
//  MockPostsData.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

@testable import SvitlaApp

enum MockPostsData: MockDataProtocol {
	
	// MARK: - MockDataProvider Conformance
	
	/// Creates a single post with given ID
	static func single(id: Int = 1) -> Post {
		Post(
			id: id,
			userId: 1,
			title: "Test Post \(id)",
			body: "This is the body content for test post \(id). Lorem ipsum dolor sit amet."
		)
	}
	
	/// Creates multiple posts with sequential IDs
	static func multiple(count: Int = 3) -> [Post] {
		(1...count).map { single(id: $0) }
	}
	
	// MARK: - Specialized Factory Methods
	
	/// Creates a single post for a specific user
	static func single(id: Int = 1, userId: Int) -> Post {
		Post(
			id: id,
			userId: userId,
			title: "Test Post \(id)",
			body: "This is the body content for test post \(id). Lorem ipsum dolor sit amet."
		)
	}
	
	/// Creates multiple posts for a specific user
	static func multiple(count: Int = 3, userId: Int) -> [Post] {
		(1...count).map { single(id: $0, userId: userId) }
	}
	
	// MARK: - Convenience Accessors
	
	/// Quick access to standard test posts
	static var standard: [Post] { multiple(count: 3) }
	
	/// Single default post for simple tests
	static var `default`: Post { single() }
}


