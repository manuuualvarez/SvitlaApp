//
//  AppCoordinator.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import SwiftUI

struct AppCoordinator: View {
	
	@Environment(AuthService.self) private var authService
	
	var body: some View {
		Group {
			if authService.isAuthenticated {
				PostsListView(viewModel: PostsListViewModel(authService: authService))
			} else {
				LoginView()
			}
		}
		.animation(.easeInOut, value: authService.isAuthenticated)
	}
}

#Preview {
	AppCoordinator()
		.environment(AuthService())
}
