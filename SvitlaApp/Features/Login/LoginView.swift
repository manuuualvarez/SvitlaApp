//
//  LoginView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import SwiftUI

struct LoginView: View {
	@Environment(AuthService.self) private var authService
	@State private var viewModel: LoginViewModel?
	
	var body: some View {
		ScrollView {
			VStack(spacing: 24) {
				Spacer()
					.frame(height: 60)
				headerView
				inputsView
				callToActionsView
				// Error message
				if let errorMessage = viewModel?.errorMessage {
					Text(errorMessage)
						.font(.caption)
						.foregroundStyle(.red)
						.multilineTextAlignment(.center)
						.padding(.horizontal, 32)
						.accessibilityIdentifier("errorMessage")
				}
				Spacer()
			}
		}
		.background(Color(.systemBackground))
		.onAppear {
			if viewModel == nil {
				viewModel = LoginViewModel(authService: authService)
			}
		}
	}
	
	// MARK: - Views
	private var headerView: some View {
		VStack {
			Image("svitla_logo")
				.font(.system(size: 60))
				.foregroundStyle(.tint)
				.cornerRadius(8)
				.accessibilityLabel("Login Logo")
				.accessibilityIdentifier("loginLogo")
			
			Text("Welcome 👋")
				.font(.largeTitle)
				.fontWeight(.bold)
				.accessibilityIdentifier("welcomeText")
		}
	}
	
	private var inputsView: some View {
		VStack(spacing: 16) {
			TextField("Email", text: Binding(
				get: { viewModel?.email ?? "" },
				set: { viewModel?.email = $0 }
			))
			.textFieldStyle(.roundedBorder)
			.textContentType(.emailAddress)
			.autocapitalization(.none)
			.accessibilityIdentifier("emailTextField")
			
			SecureField("Password", text: Binding(
				get: { viewModel?.password ?? "" },
				set: { viewModel?.password = $0 }
			))
			.textFieldStyle(.roundedBorder)
			.textContentType(.password)
			.accessibilityIdentifier("passwordTextField")
		}
		.padding(.horizontal, 32)
	}
	
	private var callToActionsView: some View {
		VStack(spacing: 12) {
			Button {
				Task {
					await viewModel?.login()
				}
			} label: {
				if viewModel?.isLoading == true {
					ProgressView()
						.tint(.white)
						.frame(maxWidth: .infinity)
				} else {
					Text("Sign In")
						.fontWeight(.semibold)
						.frame(maxWidth: .infinity)
				}
			}
			.buttonStyle(.borderedProminent)
			.controlSize(.large)
			.disabled(viewModel?.isLoading == true)
			.accessibilityIdentifier("signInButton")
			
			Button {
				Task {
					await viewModel?.continueAsGuest()
				}
			} label: {
				Text("Continue as guess")
					.fontWeight(.medium)
					.frame(maxWidth: .infinity)
			}
			.buttonStyle(.bordered)
			.controlSize(.large)
			.disabled(viewModel?.isLoading == true)
			.accessibilityIdentifier("continueAsGuestButton")
		}
		.padding(.horizontal, 32)
	}
}

#Preview {
	LoginView()
		.environment(AuthService())
}
