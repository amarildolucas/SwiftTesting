//
//  FakeUserDefaults.swift
//  SwiftTestingTests
//
//  Created by Amarildo Lucas on 11/11/25.
//

import Foundation
@testable import SwiftTesting

// The lightweight, in-memory fake object
class FakeUserDefaults: UserDefaultsProtocol {
	var values: [String: Any] = [:]
	
	func bool(forKey defaultName: String) -> Bool {
		values[defaultName] as? Bool ?? false
	}
	
	func double(forKey defaultName: String) -> Double {
		values[defaultName] as? Double ?? .zero
	}
	
	func set(_ value: Bool, forKey defaultName: String) {
		values[defaultName] = value
	}
	
	func set(_ value: Double, forKey defaultName: String) {
		values[defaultName] = value
	}
}
