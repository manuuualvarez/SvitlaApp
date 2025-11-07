//
//  ImageLoader.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//
import SwiftUI

/// Observable image loader for async image loading with caching
@MainActor
@Observable
final class ImageLoader {
	var image: UIImage?
	var isLoading = false
	
	private static let cache = NSCache<NSString, UIImage>()
	
	func load(from urlString: String) async {
		guard let url = URL(string: urlString) else { return }
		
		// Check cache first
		if let cachedImage = Self.cache.object(forKey: urlString as NSString) {
			self.image = cachedImage
			return
		}
		
		isLoading = true
		defer { isLoading = false }
		
		do {
			let (data, _) = try await URLSession.shared.data(from: url)
			if let loadedImage = UIImage(data: data) {
				Self.cache.setObject(loadedImage, forKey: urlString as NSString)
				self.image = loadedImage
			}
		} catch {
			// Silent fail for images
		}
	}
}
