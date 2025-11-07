//
//  Post.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

	// Struct(Value type): Faster and lighter. Do not need a reference value, this value is not changes on the Heap.
struct Post: Codable, Identifiable, Equatable {
	let id: Int
	let userId: Int
	let title: String
	let body: String
}
