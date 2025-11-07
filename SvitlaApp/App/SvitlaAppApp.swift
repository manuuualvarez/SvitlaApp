//
//  SvitlaAppApp.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 06/11/2025.
//

import SwiftUI

@main
struct SvitlaAppApp: App {
	@State private var authService: AuthService
	
	init() {
		// Clear session for UI testing BEFORE creating AuthService
		if CommandLine.arguments.contains("--uitesting") {
			UserDefaults.standard.removeObject(forKey: "api_key")
			UserDefaults.standard.removeObject(forKey: "is_guest")
			UserDefaults.standard.synchronize()
		}
		// Initialize AuthService after clearing (if needed)
		_authService = State(initialValue: AuthService())
	}
	
    var body: some Scene {
        WindowGroup {
			AppCoordinator()
				.environment(authService)
				.tint(.orange)
        }
    }
}
