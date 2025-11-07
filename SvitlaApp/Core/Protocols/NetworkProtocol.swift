//
//  NetworkProtocol.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//

import Foundation

protocol NetworkProtool: Actor {
	func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}
