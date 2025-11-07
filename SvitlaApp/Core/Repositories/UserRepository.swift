//
//  UserRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

// Actor is a reference value (storaged in the Heap), like a class but thread-safe (avoinding race conditions)
actor UserRepository: UserRepositoryProtocol {
	
	private let networkClient: NetworkClient
	
	init() async {
		self.networkClient = await NetworkClient()
	}
	
	func fetchUsers(apiKey: String) async throws -> [User] {
		let endpoint = await Endpoint.users(apiKey: apiKey)
		return try await networkClient.request(endpoint)
	}
}
