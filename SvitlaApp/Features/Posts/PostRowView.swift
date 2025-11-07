//
//  PostRowView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//


import SwiftUI

struct PostRowView: View {
	
	let post: Post
	let user: User?
	let onUserTap: () -> Void
	
	var body: some View {
		VStack(alignment: .leading, spacing: 12) {
			// User Data
			userHeaderView
			// Post Data
			PostView(post: post)
		}
		.padding()
		.background(Color(.secondarySystemBackground))
		.cornerRadius(12)
		.shadow(radius: 2)
		.accessibilityIdentifier("postRow_\(post.id)")
	}
	
	
	private var userHeaderView: some View {
		HStack(spacing: 12) {
			AvatarView(urlString: user?.avatar, size: 40)
				.accessibilityIdentifier("postAvatar_\(user?.id ?? 0)")
				.onTapGesture {
					onUserTap()
				}
			
			Text(user?.username ?? "Unknown")
				.font(.headline)
				.accessibilityIdentifier("postUsername_\(user?.id ?? 0)")
				.onTapGesture {
					onUserTap()
				}
			
			Spacer()
		}
	}
}

#Preview {
	PostRowView(
		post: Post(id: 1, userId: 1, title: "Test Post", body: "This is a test post body"),
		user: User(id: 1, name: "John Doe", username: "johndoe", email: "john@test.com", avatar: nil),
		onUserTap: {}
	)
	.padding()
}
