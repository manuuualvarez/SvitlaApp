//
//  UserInfoView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//


import SwiftUI

struct UserInfoView: View {
	
	let user: User
	let onDismiss: () -> Void
	
	@State private var offset: CGFloat = 0
	@State private var isDragging = false
	
	var body: some View {
		ZStack {
			// Background overlay
			Color.black.opacity(0.4)
				.ignoresSafeArea()
				.onTapGesture {
					dismissModal()
				}
				.accessibilityIdentifier("userInfoModalBackground")
			
			// Modal content
			VStack {
				Spacer()
				
				VStack(spacing: 0) {
					// Drag indicator
					RoundedRectangle(cornerRadius: 3)
						.fill(Color.secondary.opacity(0.5))
						.frame(width: 40, height: 6)
						.padding(.top, 12)
						.accessibilityIdentifier("userInfoDragIndicator")
					
					// Content
					userDataView
				}
				.background(Color(.systemBackground))
				.clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
				.accessibilityIdentifier("userInfoModalContent")
				.offset(y: offset)
				.gesture(
					DragGesture()
						.onChanged { value in
							isDragging = true
							if value.translation.height > 0 {
								offset = value.translation.height
							}
						}
						.onEnded { value in
							isDragging = false
							if value.translation.height > 100 {
								dismissModal()
							} else {
								withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
									offset = 0
								}
							}
						}
				)
			}
			.ignoresSafeArea(edges: .bottom)
		}
		.transition(.move(edge: .bottom).combined(with: .opacity))
		.onAppear {
			withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
				offset = 0
			}
		}
	}
	
	// MARK: - Views
	private var userDataView: some View {
		VStack(spacing: 32) {
				// Avatar
			AvatarView(urlString: user.avatar, size: 100)
				.accessibilityIdentifier("userInfoAvatar")
			
				// User info
			VStack(spacing: 12) {
				Text(user.username)
					.font(.title2)
					.fontWeight(.bold)
					.accessibilityIdentifier("userInfoUsername")
				
				HStack(spacing: 8) {
					Text(user.email)
						.font(.body)
						.foregroundStyle(.secondary)
						.accessibilityIdentifier("userInfoEmail")
					
					if !EmailValidator.isValid(email: user.email) {
						Image(systemName: "exclamationmark.triangle.fill")
							.foregroundStyle(.yellow)
							.font(.body)
							.accessibilityIdentifier("userInfoEmailWarning")
					}
				}
			}
		}
		.padding(.vertical, 40)
		.frame(maxWidth: .infinity)
	}
	// MARK: - Private methods
	private func dismissModal() {
		withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
			offset = 500
		}
		DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
			onDismiss()
		}
	}
}

#Preview {
	UserInfoView(user: User(
		id: 1,
		name: "John Doe",
		username: "johndoe",
		email: "john@test.com",
		avatar: nil
	)) {
		print("Dismissed")
	}
}
