//
//  GenericModernGenerics-8.3.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 8.3: Modern Swift Generics
//  Write two versions of a function that checks whether a passed-in value equals a stored constant:
//  One using `some Equatable` in the parameter. One using `any Equatable`.
//  In a comment, write 2-3 lines explaining when you would pick each.
//

import Foundation

private let storedConstant: Int = 100

// Using `some Equatable`
public func isEqualToConstantSome(_ value: some Equatable) -> Bool {
    guard let intValue = value as? Int else { return false }
    return intValue == storedConstant
}

// Using `any Equatable`
public func isEqualToConstantAny(_ value: any Equatable) -> Bool {
    guard let intValue = value as? Int else { return false }
    return intValue == storedConstant
}

/*
 EXPLANATION (When to pick each):
 - Pick `some Equatable` by default: Use it when working with a single specific type at compile time.
 - It is faster and works like standard generics (<T: Equatable>).
 - Pick `any Equatable` only when needed: Use it when you need to store or mix different types together at runtime (like an array holding Ints, Strings, and Bools).
*/

// Demo execution struct for Problem 8.3
public struct GenericModernGenerics_8_3 {
    public static func runDemo() {
        // Using 'some Equatable'
        print("Is 100 equal to constant?:", isEqualToConstantSome(100)) // Output: true
        print("Is 50 equal to constant?:", isEqualToConstantSome(50))   // Output: false
        print("Is String equal to constant?:", isEqualToConstantSome("100")) // Output: false

        // Using 'any Equatable'
        let boxedValue: any Equatable = 100
        print("Is boxed 100 equal to constant?:", isEqualToConstantAny(boxedValue)) // Output: true
        print("Is 50 equal to constant?:", isEqualToConstantAny(50)) // Output: false
    }
}
