//
//  GenericModernGenerics-8.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 8.1: Modern Swift Generics
//  Write a function makeSequence(from:) that returns numbers from 1 to n.
//  The return type must use some Sequence<Int>, not a concrete type like [Int] or Range<Int>.
//

import Foundation

// Returns an Sequence of Int from 1 to n using the 'some'.
public func makeSequence(from n: Int) -> some Sequence<Int> {
    return 1...max(1, n)
}

// Demo execution struct for Problem 8.1
public struct GenericModernGenerics_8_1 {
    public static func runDemo() {
        let sequence = makeSequence(from: 5)
        
        print("Elements in sequence from 1 to 5:")
        for number in sequence {
            print(number)
        }
    }
}
