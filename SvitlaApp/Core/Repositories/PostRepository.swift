//
//  PostRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

// Actor is a reference value (storaged in the Heap), like a class but thread-safe (avoinding race conditions)
actor PostRepository: PostRepositoryProtocol {
	
	private let networkClient: NetworkProtool
	
	init() async {
		self.networkClient = await NetworkClient()
	}
	
	func fetchPosts(apiKey: String, userId: Int?) async throws -> [Post] {
		let endpoint = await Endpoint.posts(apiKey: apiKey, userId: userId)
		return try await networkClient.request(endpoint)
	}
}
