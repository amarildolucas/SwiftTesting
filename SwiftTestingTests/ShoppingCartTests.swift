//
//  ShoppingCartTests.swift
//  SwiftTestingTests
//
//  Created by Amarildo Lucas on 11/11/25.
//

import Testing
@testable import SwiftTesting

@Suite("Shopping Cart Tests")
struct ShoppingCartTests {
	@Test("Cart total is saved correctly")
	func testSaveCartTotal_storesValue() {
		// Arrange
		let fakeUserDefaults = FakeUserDefaults()
		let sut = ShoppingCart(userDefaults: fakeUserDefaults)
		
		// Act
		sut.saveCartTotal(75.50)
		
		// Assert
		let cartTotal = fakeUserDefaults.values["CartTotal"] as? Double
		#expect(cartTotal == 75.50)
	}
	
	@Test("Free shipping is enabled for orders over threshold")
	func testFreeShipping_whenTotalExceedsTreshold() {
		// Arrange
		let fakeUserDefaults = FakeUserDefaults()
		let sut = ShoppingCart(userDefaults: fakeUserDefaults)
		
		// Act
		sut.saveCartTotal(60) // Above 50 threshold
		
		// Assert
		let isFreeShippingEligible = fakeUserDefaults.values["FreeShippingEligible"] as? Bool
		#expect(isFreeShippingEligible == true)
	}
	
	@Test("Loyalty members get additional 10% discount")
	func testLoyaltyDiscount_addsExtraPercentage() {
		// Arrange
		let fakeUserDefaults = FakeUserDefaults()
		fakeUserDefaults.set(true, forKey: "IsLoyaltyMember")
		fakeUserDefaults.set(0.15, forKey: "CurrentDiscount")
		let sut = ShoppingCart(userDefaults: fakeUserDefaults)
		
		// Act
		let totalDiscount = sut.getCurrentDiscount()
		
		// Assert
		#expect(totalDiscount == 0.25) // 15 + 10 loyalty bonus
	}
}
