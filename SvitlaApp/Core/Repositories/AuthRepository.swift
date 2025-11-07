//
//  AuthRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

// Actor is a reference value (storaged in the Heap), like a class but thread-safe (avoinding race conditions)
actor AuthRepository: AuthRepositoryProtocol {
	private var networkClient: NetworkProtool?
	private var authResponse: AuthResponse?
		
	private func initializeClient() async {
		if networkClient == nil {
			networkClient = await NetworkClient()
		}
	}
	
	func login(username: String?, password: String?) async throws -> String {
		await initializeClient()
		
		guard let networkClient = networkClient else {
			throw APIError.unknown
		}
		
		let endpoint = await Endpoint.login(username: username, password: password)
		self.authResponse = try await networkClient.request(endpoint)
		guard let response = authResponse else {
			throw APIError.unknown
		}
		return response.apiKey
	}
}

