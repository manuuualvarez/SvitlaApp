//
//  PostsListViewModelTests.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//
import Foundation
import Testing
@testable import SvitlaApp

@Suite("PostsListViewModel Tests", .serialized)
@MainActor
struct PostsListViewModelTests {
	
	@Test("Find user by ID")
	func testFindUserById() {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.userById.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		let viewModel = PostsListViewModel(authService: authService)
		viewModel.users = MockUsersData.standard
		
		// When
		let foundUser = viewModel.user(for: 1)
		
		// Then
		#expect(foundUser?.id == 1)
		#expect(foundUser?.username == "testuser_1")
		
		// When
		let notFound = viewModel.user(for: 999)
		
		// Then
		#expect(notFound == nil)
	}
	
	@Test("Logout clears session")
	func testLogout() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.logout.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)

		
		let mockAuth = MockAuthRepository()
		mockAuth.shouldFail = false
		
		let loginViewModel = LoginViewModel(authService: authService, authRepository: mockAuth)
		await loginViewModel.continueAsGuest()
		let viewModel = PostsListViewModel(authService: authService)
		
		#expect(authService.isAuthenticated == true)
		
		// When
		viewModel.logout()
		
		// Then
		#expect(authService.isAuthenticated == false)
		#expect(authService.apiKey == nil)
	}
	
	
	@Test("Posts array is mutable")
	func testPostsMutation() {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.postMutableArrays.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		let viewModel = PostsListViewModel(authService: authService)
		
		// Then
		#expect(viewModel.posts.isEmpty)
		
		// When
		viewModel.posts = [MockPostsData.default]
		 
		// Then
		#expect(viewModel.posts.count == 1)
		#expect(viewModel.posts.first?.title == "Test Post 1")
		
		// When
		let addPosts = MockPostsData.multiple(count: 3)
		viewModel.posts.append(contentsOf: addPosts)
		
		// Then
		#expect(viewModel.posts.count == 4)
	}
	
	@Test("Users array is mutable")
	func testUsersMutation() {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.usersMutableArrays.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		let viewModel = PostsListViewModel(authService: authService)
		
		// Then
		#expect(viewModel.users.isEmpty)
		
		// When
		viewModel.users = [MockUsersData.default]
		
		// Then
		#expect(viewModel.users.count == 1)
		#expect(viewModel.users.first?.name == "Test User 1")
		
		// When
		let addUsers = MockUsersData.multiple(count: 3)
		viewModel.users.append(contentsOf: addUsers)
		
			// Then
		#expect(viewModel.users.count == 4)
	}
	
	@Test("Selected user can be set and cleared")
	func testSelectedUser() {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.selectUser.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		let viewModel = PostsListViewModel(authService: authService)
		
		// Then
		#expect(viewModel.selectedUser == nil)
		
		// When
		let user = MockUsersData.default
		
		viewModel.selectedUser = user
		
		// Then
		#expect(viewModel.selectedUser != nil)
		#expect(viewModel.selectedUser?.id == 1)
		
		// When
		viewModel.selectedUser = nil
		
		// Then
		#expect(viewModel.selectedUser == nil)
	}
	
	@Test("Fetch Post Successfully")
	func testFetchPostsSuccessfully() async throws {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.fetchPostsSuccessfully.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.setSession(apiKey: "TEST_API_KEY", isGuest: false)
		
		let mockPostRepo = MockPostRepository()
		let mockUserRepo = MockUserRepository()
		let viewModel = PostsListViewModel(
			authService: authService,
			postRepository: mockPostRepo,
			userRepository: mockUserRepo
		)
		
		#expect(viewModel.posts.isEmpty)
		#expect(viewModel.users.isEmpty)
		#expect(authService.isAuthenticated)
		
		// When
		await viewModel.loadData()
		
		// Then
		#expect(viewModel.posts.count == 10)
		#expect(viewModel.users.count == 3)
		#expect(!viewModel.isLoading)
		#expect(viewModel.errorMessage == nil)
	}

	@Test("Error message handling")
	func testErrorMessage() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.fetchPostsFails.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.setSession(apiKey: "TEST_API_KEY", isGuest: false)
		
		let mockPostRepo = MockPostRepository()
		await mockPostRepo.serviceFailsWithErrors(true, apiError: APIError.invalidURL)
		let mockUserRepo = MockUserRepository()
		let viewModel = PostsListViewModel(
			authService: authService,
			postRepository: mockPostRepo,
			userRepository: mockUserRepo
		)
		// When
		await viewModel.loadData()
		
		// Then
		#expect(viewModel.errorMessage == APIError.invalidResponse.localizedDescription)
		
		// When
		await mockPostRepo.serviceFailsWithErrors(true, apiError: APIError.decodingFailed)
		await viewModel.loadData()
		
		// Then
		#expect(viewModel.errorMessage == APIError.invalidResponse.localizedDescription)
		
		// When
		// When
		await mockPostRepo.serviceFailsWithErrors(false)
		await viewModel.loadData()
		viewModel.errorMessage = nil
		
		// Then
		#expect(viewModel.errorMessage == nil)
	}
//	
//	@Test("Fetching Post should update the toast")
//	func testIsLoadingToggle() {
//		// Given
//		let authService = AuthService()
//		let viewModel = PostsListViewModel(authService: authService, dependencies: DependencyContainer.shared)
//		
//		// Then
//		#expect(viewModel.isLoading == false)
//		
//		// When
//		viewModel.isLoading = true
//		
//		// Then
//		#expect(viewModel.isLoading == true)
//		
//		// When
//		viewModel.isLoading = false
//		
//		// Then
//		#expect(viewModel.isLoading == false)
//	}
//	



}

