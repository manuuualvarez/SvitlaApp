//
//  LoginViewModel.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

/// Manages login screen state and business logic
/// As a class, it's stored in a Heap (across multi-thread)...
@MainActor
@Observable
final class LoginViewModel {
	
	var email = ""
	var password = ""
	var isLoading = false
	var errorMessage: String?
	
	private var authRepository: AuthRepositoryProtocol?
	private let authService: AuthService
	
	init(authService: AuthService, authRepository: AuthRepositoryProtocol? = nil) {
		self.authService = authService
		self.authRepository = authRepository
	}
	
	private func initializeRepository() async {
		if authRepository == nil {
			authRepository = AuthRepository()
		}
	}
	
	/// Attempts login with credentials
	func login() async {
		await initializeRepository()
		
		guard !email.isEmpty, !password.isEmpty else {
			errorMessage = "Please enter username and password"
			return
		}
		
		guard let authRepository = authRepository else { return }
		
		isLoading = true
		errorMessage = nil
		
		do {
			let apiKey = try await authRepository.login(username: email, password: password)
			authService.setSession(apiKey: apiKey, isGuest: false)
		} catch {
			errorMessage = error.localizedDescription
		}
		
		isLoading = false
	}
	
	/// Continues as guest without credentials
	func continueAsGuest() async {
		await initializeRepository()
		
		guard let authRepository = authRepository else { return }
		
		isLoading = true
		errorMessage = nil
		
		do {
			let apiKey = try await authRepository.login(username: nil, password: nil)
			authService.setSession(apiKey: apiKey, isGuest: true)
		} catch {
			errorMessage = error.localizedDescription
		}
		
		isLoading = false
	}
}
