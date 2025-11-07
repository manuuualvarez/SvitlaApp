//
//  AuthService.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//
import SwiftUI

@MainActor
@Observable
final class AuthService {
	private(set) var apiKey: String?
	private(set) var isGuest: Bool = false
	
	private let userDefaults: UserDefaults
	private let apiKeyKey = "api_key"
	private let isGuestKey = "is_guest"
	
	init(userDefaults: UserDefaults = .standard) {
		self.userDefaults = userDefaults
		loadSession()
	}
	
	/// Stores API key and session type
	func setSession(apiKey: String, isGuest: Bool) {
		self.apiKey = apiKey
		self.isGuest = isGuest
		userDefaults.set(apiKey, forKey: apiKeyKey)
		userDefaults.set(isGuest, forKey: isGuestKey)
	}
	
	/// Clears current session
	func clearSession() {
		self.apiKey = nil
		self.isGuest = false
		userDefaults.removeObject(forKey: apiKeyKey)
		userDefaults.removeObject(forKey: isGuestKey)
	}
	
	/// Loads saved session if exists
	private func loadSession() {
		self.apiKey = userDefaults.string(forKey: apiKeyKey)
		self.isGuest = userDefaults.bool(forKey: isGuestKey)
	}
	
	/// Checks if user is authenticated
	var isAuthenticated: Bool {
		apiKey != nil
	}
}
