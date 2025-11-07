//
//  MockPostRepository.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation
@testable import SvitlaApp


actor MockPostRepository: PostRepositoryProtocol {
	var shouldFail = false
	var apiError: APIError?
	
	func fetchPosts(apiKey: String, userId: Int?) async throws -> [Post] {
		if shouldFail {
			throw APIError.invalidResponse
		}
		return MockPostsData.multiple(count: 10)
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
