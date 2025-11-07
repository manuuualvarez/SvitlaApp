//
//  PostView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import SwiftUI

struct PostView: View {
	let post: Post
	
    var body: some View {
		VStack(alignment: .leading, spacing: 8) {
			Text(post.title)
				.font(.subheadline)
				.fontWeight(.semibold)
				.lineLimit(2)
				.accessibilityIdentifier("postTitle_\(post.id)")
			
			Text(post.body)
				.font(.body)
				.foregroundStyle(.secondary)
				.lineLimit(3)
				.accessibilityIdentifier("postBody_\(post.id)")
		}
    }
}

#Preview {
	PostView(post: Post(id: 1, userId: 1, title: "Test Post", body: "This is a test post body"))
}
