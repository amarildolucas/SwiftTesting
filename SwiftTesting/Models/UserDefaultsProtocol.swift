//
//  UserDefaultsProtocol.swift
//  SwiftTesting
//
//  Created by Amarildo Lucas on 11/11/25.
//

import Foundation

// Define the contract
protocol UserDefaultsProtocol {
	func bool(forKey defaultName: String) -> Bool
	func double(forKey defaultName: String) -> Double
	func set(_ value: Bool, forKey defaultName: String)
	func set(_ value: Double, forKey defaultName: String)
}

// Make the real object conform
extension UserDefaults: UserDefaultsProtocol {}
