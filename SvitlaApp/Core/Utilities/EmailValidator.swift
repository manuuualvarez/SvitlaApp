//
//  EmailValidator.swift
//  SvitlaApp
//
//  Created by Manuel Alvarez on 07/11/2025.
//


import Foundation

/// Validates email domain according to requirements
struct EmailValidator {
	
	/// Validates if email has a valid domain (.com, .net, .biz)
	static func isValid(email: String) -> Bool {
		let components = email.components(separatedBy: "@")
		guard components.count == 2 else { return false }
		
		// Validate local part (before @) is not empty
		let localPart = components[0]
		guard !localPart.isEmpty else { return false }
		
		// Validate domain part
		let domain = components[1]
		let domainParts = domain.components(separatedBy: ".")
		
		// Domain must have at least 2 parts (e.g., example.com)
		guard domainParts.count >= 2 else { return false }
		
		// All domain parts must be non-empty
		guard domainParts.allSatisfy({ !$0.isEmpty }) else { return false }
		
		// Check top-level domain
		guard let topLevelDomain = domainParts.last else { return false }
		let validDomains = ["com", "net", "biz"]
		return validDomains.contains(topLevelDomain.lowercased())
	}
}
