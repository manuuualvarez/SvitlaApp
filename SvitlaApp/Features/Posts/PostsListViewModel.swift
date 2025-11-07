//
//  PostsListViewModel.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

/// Manages posts list state and business logic
/// As a class, it's stored in a Heap (across multi-thread)...
@MainActor
@Observable
final class PostsListViewModel {
	
	var posts: [Post] = []
	var users: [User] = []
	var isLoading = false
	var errorMessage: String?
	var selectedUser: User?
	
	private var postRepository: PostRepositoryProtocol?
	private var userRepository: UserRepositoryProtocol?
	private let authService: AuthService
	
	init(authService: AuthService, postRepository: PostRepositoryProtocol? = nil, userRepository: UserRepositoryProtocol? = nil) {
		self.authService = authService
		self.postRepository = postRepository
		self.userRepository = userRepository
	}
	
	private func initializeRepositories() async {
		if postRepository == nil {
			postRepository = await PostRepository()
		}
		if userRepository == nil {
			userRepository = await UserRepository()
		}
	}
	
	/// Fetches posts and users
	func loadData() async {
		await initializeRepositories()
		
		guard let apiKey = authService.apiKey,
			  let postRepository = postRepository,
			  let userRepository = userRepository else { return }
		
		isLoading = true
		errorMessage = nil
		
		do {
			self.posts = try await postRepository.fetchPosts(apiKey: apiKey, userId: nil)
			self.users = try await userRepository.fetchUsers(apiKey: apiKey)
		} catch {
			errorMessage = error.localizedDescription
		}
		
		isLoading = false
	}
	
	/// Finds user by ID
	func user(for userId: Int) -> User? {
		users.first { $0.id == userId }
	}
	
	/// Logs out current session
	func logout() {
		authService.clearSession()
	}
	
	var isGuest: Bool {
		authService.isGuest
	}
}
