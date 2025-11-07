//
//  LoginViewModelTests.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation
import Testing
@testable import SvitlaApp

@Suite("LoginViewModel Tests", .serialized)
@MainActor
struct LoginViewModelTests {
	
	@Test("Login with empty email shows error")
	func testLoginWithEmptyEmail() async {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		viewModel.email = ""
		viewModel.password = "password"
		
		// When
		await viewModel.login()
		
		// Then
		#expect(viewModel.errorMessage == "Please enter username and password")
		#expect(viewModel.isLoading == false)
	}
	
	@Test("Login with empty password shows error")
	func testLoginWithEmptyPassword() async {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		viewModel.email = "test@example.com"
		viewModel.password = ""
		
		// When
		await viewModel.login()
		
		// Then
		#expect(viewModel.errorMessage == "Please enter username and password")
		#expect(viewModel.isLoading == false)
	}
	
	@Test("Login with empty credentials shows error")
	func testLoginWithEmptyCredentials() async {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		viewModel.email = ""
		viewModel.password = ""
		
		// When
		await viewModel.login()
		
		// Then
		#expect(viewModel.errorMessage == "Please enter username and password")
		#expect(viewModel.isLoading == false)
	}

	@Test("Email property is mutable")
	func testEmailMutation() {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		
		// When
		viewModel.email = "test@example.com"
		
		// Then
		#expect(viewModel.email == "test@example.com")
		
		// When
		viewModel.email = "another@example.net"
		
		// Then
		#expect(viewModel.email == "another@example.net")
	}
	
	@Test("Password property is mutable")
	func testPasswordMutation() {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		
		// When
		viewModel.password = "password123"
		
		// Then
		#expect(viewModel.password == "password123")
		
		// When
		viewModel.password = "newpassword"
		
		// Then
		#expect(viewModel.password == "newpassword")
	}

	@Test("Error message can be set and cleared")
	func testErrorMessageHandling() {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		
		// Then
		#expect(viewModel.errorMessage == nil)
		
		// When
		viewModel.errorMessage = "Test error"
		
		// Then
		#expect(viewModel.errorMessage == "Test error")
		
		// When
		viewModel.errorMessage = nil
		
		// Then
		#expect(viewModel.errorMessage == nil)
	}
	
	@Test("isLoading can be toggled")
	func testIsLoadingToggle() {
		// Given
		let authService = AuthService()
		let viewModel = LoginViewModel(authService: authService)
		
		// Then
		#expect(viewModel.isLoading == false)
		
		// When
		viewModel.isLoading = true
		
		// Then
		#expect(viewModel.isLoading == true)
		
		// When
		viewModel.isLoading = false
		
		// Then
		#expect(viewModel.isLoading == false)
	}
	
	@Test("ViewModel initializes with AuthService")
	func testInitializationWithAuthService() {
		// Given
		let authService = AuthService()
		authService.setSession(apiKey: "TEST_KEY", isGuest: false)
		
		// When
		let viewModel = LoginViewModel(authService: authService)
		
		// Then
		#expect(viewModel.email == "")
		#expect(viewModel.password == "")
	}

	
	@Test("Login success sets auth session")
	func testLoginSuccessSetsSession() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.loginSuccess.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.clearSession()
		
		let mockRepo = MockAuthRepository()
		mockRepo.mockApiKey = "SUCCESS_API_KEY_12345"
		mockRepo.shouldFail = false
				
		let viewModel = LoginViewModel(authService: authService, authRepository: mockRepo)
		viewModel.email = "test@example.com"
		viewModel.password = "password123"
		
		#expect(!authService.isAuthenticated)
		
		// When
		await viewModel.login()
		
		// Then
		#expect(authService.isAuthenticated)
		#expect(authService.apiKey == "SUCCESS_API_KEY_12345")
		#expect(!authService.isGuest)
		#expect(viewModel.errorMessage == nil)
		#expect(!viewModel.isLoading)
		
		// Cleanup
		authService.clearSession()
		testDefaults.removePersistentDomain(forName: "test.loginSuccess")
		#expect(authService.apiKey == nil)
	}
	
	@Test("Login failure shows error message")
	func testLoginFailureShowsError() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.loginFailure.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.clearSession()
		
		let mockRepo = MockAuthRepository()
		mockRepo.shouldFail = true
				
		let viewModel = LoginViewModel(authService: authService, authRepository: mockRepo)
		viewModel.email = "test@example.com"
		viewModel.password = "wrongpassword"
		
		// When
		await viewModel.login()
		
		// Then
		#expect(!authService.isAuthenticated)
		#expect(viewModel.errorMessage != nil)
		#expect(!viewModel.isLoading)
		#expect(authService.apiKey == nil)
	}
	
	@Test("Continue as guest sets guest session")
	func testContinueAsGuestSuccess() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.guestSuccess.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.clearSession()
		
		let mockRepo = MockAuthRepository()
		mockRepo.mockApiKey = "GUEST_API_KEY"
		mockRepo.shouldFail = false
		
		let viewModel = LoginViewModel(authService: authService, authRepository: mockRepo)
		
		#expect(!authService.isAuthenticated)
		
		// When
		await viewModel.continueAsGuest()
		
		// Then
		#expect(authService.isAuthenticated)
		#expect(authService.apiKey == "GUEST_API_KEY")
		#expect(authService.isGuest)
		#expect(viewModel.errorMessage == nil)
		#expect(!viewModel.isLoading)
		
		authService.clearSession()
		testDefaults.removePersistentDomain(forName: "test.guestSuccess")
		#expect(authService.apiKey == nil)
	}
	
	@Test("Continue as guest failure shows error")
	func testContinueAsGuestFailure() async {
		// Given
		let testDefaults = UserDefaults(suiteName: "test.guestFailure.\(UUID().uuidString)")!
		let authService = AuthService(userDefaults: testDefaults)
		authService.clearSession()
		
		let mockRepo = MockAuthRepository()
		mockRepo.shouldFail = true
		
		let viewModel = LoginViewModel(authService: authService, authRepository: mockRepo)
		
		// When
		await viewModel.continueAsGuest()
		
		// Then
		#expect(!authService.isAuthenticated)
		#expect(viewModel.errorMessage != nil)
		#expect(!viewModel.isLoading)
		
		// Cleanup
		authService.clearSession()
		testDefaults.removePersistentDomain(forName: "test.guestFailure")
		#expect(authService.apiKey == nil)
	}
}
