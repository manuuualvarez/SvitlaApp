//
//  EnvironmentKeys.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import SwiftUI

	/// Environment key for AuthService
private struct AuthServiceKey: EnvironmentKey {
	static let defaultValue = AuthService()
}

extension EnvironmentValues {
	var authService: AuthService {
		get { self[AuthServiceKey.self] }
		set { self[AuthServiceKey.self] = newValue }
	}
}
