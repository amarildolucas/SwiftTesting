//
//  ShoppingCart.swift
//  SwiftTesting
//
//  Created by Amarildo Lucas on 08/11/25.
//

import Foundation

// Refactor the class to use the protocol
class ShoppingCart {
	var userDefaults: UserDefaultsProtocol // Dependency is now abstract
	private let freeShippingThreshold: Double = 50
	
	init(userDefaults: UserDefaultsProtocol = UserDefaults.standard) {
		self.userDefaults = userDefaults
	}
	
	var hasLoyaltyDiscount: Bool {
		userDefaults.bool(forKey: "IsLoyaltyMember")
	}
	
	func saveCartTotal(_ total: Double) {
		userDefaults.set(total, forKey: "CartTotal")
		
		// Track if user qualifies for free shipping
		if total >= freeShippingThreshold {
			userDefaults.set(true, forKey: "FreeShippingEligible")
		}
	}
	
	func getCurrentDiscount() -> Double {
		let savedDiscount = userDefaults.double(forKey: "CurrentDiscount")
		return hasLoyaltyDiscount ? savedDiscount + 0.10 : savedDiscount
	}
}
