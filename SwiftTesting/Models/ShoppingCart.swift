//
//  ShoppingCart.swift
//  SwiftTesting
//
//  Created by Amarildo Lucas on 08/11/25.
//

import Foundation

class ShoppingCart {
	private let freeShippingThreshold: Double = 50
	
	var hasLoyaltyDiscount: Bool {
		UserDefaults.standard.bool(forKey: "IsLoyaltyMember")
	}
	
	func saveCartTotal(_ total: Double) {
		UserDefaults.standard.set(total, forKey: "CartTotal")
		
		// Track if user qualifies for free shipping
		if total >= freeShippingThreshold {
			UserDefaults.standard.set(true, forKey: "FreeShippingEligible")
		}
	}
	
	func getCurrentDiscount() -> Double {
		let savedDiscount = UserDefaults.standard.double(forKey: "CurrentDiscount")
		return hasLoyaltyDiscount ? savedDiscount + 0.1 : savedDiscount
	}
}
