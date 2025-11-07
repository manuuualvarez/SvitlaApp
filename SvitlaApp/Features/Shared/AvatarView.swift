//
//  AvatarView.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//


import SwiftUI

struct AvatarView: View {
	
	let urlString: String?
	let size: CGFloat
	
	@State private var imageLoader = ImageLoader()
	
	init(urlString: String?, size: CGFloat = 40) {
		self.urlString = urlString
		self.size = size
	}
	
	var body: some View {
		Group {
			if let image = imageLoader.image {
				Image(uiImage: image)
					.resizable()
					.aspectRatio(contentMode: .fill)
			} else {
				Image(systemName: "person.circle.fill")
					.resizable()
					.foregroundStyle(.secondary)
			}
		}
		.frame(width: size, height: size)
		.clipShape(Circle())
		.task {
			if let urlString = urlString {
				await imageLoader.load(from: urlString)
			}
		}
	}
}

#Preview {
	VStack {
		AvatarView(urlString: nil, size: 60)
		AvatarView(urlString: "https://i.pravatar.cc/150?u=1", size: 60)
	}
}