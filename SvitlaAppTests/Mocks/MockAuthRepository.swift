//
//  MockAuthRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//


import Foundation
@testable import SvitlaApp

@MainActor
final class MockAuthRepository: AuthRepositoryProtocol {
	
	var shouldFail = false
	var mockApiKey = "TEST_API_KEY_12345"
	
	func login(username: String?, password: String?) async throws -> String {
		if shouldFail {
			throw APIError.unauthorized
		}
		return mockApiKey
	}
}
