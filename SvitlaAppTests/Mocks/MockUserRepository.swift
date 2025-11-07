//
//  MockUserRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation
@testable import SvitlaApp


actor MockUserRepository: UserRepositoryProtocol {
	var shouldFail = false
	var apiError: APIError?
	
	func fetchUsers(apiKey: String) async throws -> [SvitlaApp.User] {
		if shouldFail {
			throw APIError.invalidResponse
		}
		return MockUsersData.standard
	}
	
	func serviceFailsWithErrors(_ value: Bool, apiError: APIError? = nil) async {
		if value {
			self.shouldFail = true
			self.apiError = apiError ?? .decodingFailed
		} else {
			self.shouldFail = false
			self.apiError = nil
		}
	}
}
